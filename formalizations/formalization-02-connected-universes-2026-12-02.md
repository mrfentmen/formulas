# Formalization 02: Connected Universes (Theory 7 of 7, canon draft v2, rework of existing)

DRAFT ONLY. NOT FOR DEPOSIT. NOT VERIFIED AS ORIGINAL. CANON DRAFT v2
for this theory.
Del must read this himself before any deposit or publication.
This is the second formalization draft for this theory. It replaces
Formalization 01 for this theory as the working canon draft.
Formalization 01 is not edited. It stays on file.

Numbering scheme used in this file, and proposed for all seven
files: the number in the title is the draft version. 02 means
second draft. The theory number is given separately, 7 of 7.
The Time Is the Bottleneck files are the one exception to this
scheme: that theory's first draft is titled "Formalization 02"
and its second draft "Formalization 03", with the second draft
headed "canon draft v1". Under the scheme used here those two
files should be retitled Formalization 01 and Formalization 02.
That retitling is a follow up item, not done here, and no other
file is edited in this draft.

Source paper: Del's Theory of Connected Universes: The End of
Everything, DOI 10.5281/zenodo.24698397, v10, 2026-11-30, 30
pages, read in full, 2026-12-02. The Connected Universes paper
itself never mentions Only Two Infinites. The contradiction
between the two papers is on the record only in Del's own v3
note in Only Two Infinites, quoted in section 10.

What this file builds on: ~/workspace/formulizations/
06_connected_universes.md and FORMULAS_CORRECTED_2026-12-01.md
section 06, the formulizations check
(formulizations-check-2026-12-01.md) error E9, Pax walkthrough:
The_Math_Step_by_Step.pdf section 06, the formulas draft
sections 6 and 13 (formulas-all-theories-draft-2026-12-01.md),
and the Two Infinites formalizations, Formalization 01 and
Formalization 02, especially the CU contradiction, repairs
R1 to R5, the End Variable three cases, and max versus sup.
It also builds on Del's Cosmic Chain Reaction draft
(draft-cosmic-chain-reaction.md, 2026-11-30), which Del has
not read and has not approved for deposit, and which is not
verified as original. It also applies the two reviews Del
pasted on 2026-12-02, one from Claude in 7 points and one
from ChatGPT in 20 sections. Every point in both reviews is
applied here, overlaps counted once.

Labels used in this file: Definition, Assumption, Math result,
Argument, Reported result, Open. A Definition is true because
of how the terms are set up. An Assumption is a position
adopted, not proved. A Math result follows from the stated
definitions and assumptions by the steps shown. An Argument is
reasoning that is not a mathematical proof. A Reported result
comes from another paper or study, as cited in Del's paper,
and was not independently rechecked here. Open means the
question is not settled by this file. Nothing in this file is
labelled Proved for a definition. The label "Model result"
was defined in v1 but never used there, so it is removed
here rather than carried as dead vocabulary. There is no Lean
section in this file: the only Lean checks available would be
calculator checks, and prior formalizations dropped Lean from
the public version when that was all it was. Lean is listed as
a to do in section 13 instead.

## The idea in plain words

All universes are connected. None is sealed off. Because they
are connected, they hold each other up without knowing it,
through everything that happens inside them. When one universe
collapses, the collapse spreads to the next, one at a time,
each universe dying in its own way, until every universe has
fallen. When the last one falls, no change remains, and time
itself ends, because time is change. What is left is not an
empty place. It is absolute nothing.

The theory is trigger agnostic: it requires only a first
collapse, somewhere, and holds seven possible first causes at
once, none of them privileged. It requires a finite multiverse,
and it says so. It holds five candidate architectures at once,
ring, spiral, web, dot event, and a bag of marbles, and chooses
none of them. Its claims are stated so that they stand under
every one of those housings.

Del's own status for the paper, stated in it: it is one of his
theories, and its present standard is a plausible account, not
evidence. The broad originality claim fails, and the paper says
so: chain reaction destruction, bubble universes, colliding
bubbles, interacting universes, cascade failure, and time as
change are all published. The narrow claim survived the sweep:
no published source was found stating this assembly, a collapse
propagating between universes in sequence until every universe
has fallen, carried by connectedness and the removal of a
support made of everything happening inside each universe,
terminating in the end of time itself, over a finite multiverse.
Not found is not proof of absence. The sweep was a day's work.

The main change in v2 is that the cascade now has one frozen
state to run on, the group condition now carries its hidden
size dependence in the open, and the probability chapter is
rewritten: the cascade is deterministic given its structure,
so its steps are not independent coin flips, and the old
"sharp point" about q was an artifact of assuming they were.

## Symbols

| Symbol | Plain meaning | Kind |
|---|---|---|
| V | The finite set of universes, {1, ..., N} | Set |
| N | Number of universes, finite, at least 2 | Count |
| A_i | Activity of universe i: happenings inside it, dimensionless level | Level |
| A_i(t) | Activity intensity of universe i at time t, zero exactly when no change is occurring in i | Level |
| A_total | Sum of all A_i over V | Level |
| f | Flat support coupling, in (0, 1], strictly above 0 | Coefficient |
| w_ij | Neighbour weight from j to i, at least 0, symmetric | Weight |
| N(i) | Neighbours of universe i | Set |
| theta | The single shared survival line, above 0 | Threshold |
| S_i | Support of universe i | Level |
| D_i | Damage carried by universe i, at least 0 | Level |
| tau_i | Structural tolerance of universe i, above 0 | Threshold |
| s_i | Slack of universe i, S_i minus theta | Level |
| L_ij | Loss to universe i from the fall of universe j | Level |
| C | Set of fallen universes | Set |
| X_0 | Post trigger state: activities and damages after the first beginning has acted, before any fall | State |
| C_0 | Starting fallen set, the universes already failing in X_0 | Set |
| F_D(C) | Fall closure with damage: C plus every universe that falls given C | Function |
| F_{D,i}(C) | Sequential step: C plus one eligible universe i | Function |
| C_n | Fallen set after step n | Set |
| C_inf | Final fallen set, the fixed point of the cascade | Set |
| GC_D | Group condition with damage: no proper nonempty group sustains itself | Predicate |
| AL_D | Damage adjusted alone below the line: every i has A_i below theta or D_i above tau_i | Predicate |
| AL | Alone below the line, support only: every A_i is below theta | Predicate |
| q | Chance the next universe collapses given the previous collapse, in [0, 1], idealized model only | Probability |
| E[K] | Expected number of completed steps before a stall, in the idealized q model | Count |
| tau_step | Time for one step of the chain, one fall to the next | Time |
| b_k | New universes made at step k, optional extension only | Count |
| T* | Supremum, in the real numbers, of times at which some universe still stands | Time |
| t_end_i | End time of universe i | Time |

A note on shared symbols across the seven theories. Symbols do
not mean the same thing in every theory, and this file does not
reuse a symbol with a different meaning without saying so. F in
this file is the fall operator F_D, not total findings as in
Theory 4, and not public fear as in Theory 3. G in this file is
not used as a standalone symbol: in Theory 4, G is genuine
findings, and in Theory 3, G is loop gain. Tau in this file is a
tolerance tau_i and a step time tau_step, not proper time as in
Theory 5, where tau(t) is elapsed proper time. Gamma and epsilon
are input coefficients in Theory 3 and do not appear in this
file. The scale factor a(t) in Theory 5 and the adoption a(t) in
Theory 6 are different quantities with the same letter, and
neither appears here. Until a shared symbol table is agreed for
all seven formalizations, read every symbol as local to its own
file.

A note on appendix additions. The fall operator F(C), Lemmas 1
to 3, Theorems 4 and 5, Corollary 5.1, the group condition, and
the predicates used here are additions made in the formulizations
repo files 06_connected_universes.md and 05_two_infinites.md.
They are not symbols in Del's papers themselves. This file keeps
them because they make the cascade exact, and labels them as
appendix additions wherever they appear. The papers speak in
prose; the formulas are the formalization's, not the papers'.
No lemma is listed here that is not actually in this file.
The symbol e_a(s), a defect density from Theory 4, does not
appear here.

## 1. The cast, the support, and the line

Definition 1 (the cast). V = {1, ..., N} is the finite set of
universes. N is finite, and N is at least 2, because a chain
needs at least a first universe and a next one. The finitude
is not a detail of the notation. It is the completion condition
of the whole theory: the chain can finish, and time can end,
only because N is finite and there is a last universe to fall.
The paper states this demand in prose in section 8, and owns
it as a departure from eternal inflation, whose parent vacuum
keeps producing bubbles without end.

Definition 2 (activity). For each universe i, A_i is its
activity: the happenings inside it, its actions and its events,
totaling into its consequences. The paper writes this as its
own formula: A = ACTION + EVENT = CONSEQUENCES. Consequences
are not a third ingredient beside actions and events. They are
what actions and events total into, so a universe's activity
is its consequences. Species, planets, and galaxies are the
stage happenings need. They do not hold a universe up by
merely existing in it. A universe crowded with planets where
nothing ever happens contributes nothing.

Definition 2a (activity as change, added in v2). A_i(t) is
an activity intensity with the property: A_i(t) = 0 exactly
when no change is occurring in universe i at time t. This
definition is needed for the terminal condition in section 9
to connect to Assumption 2 at all. Without it, an activity
score could stay positive as a stored description of past
events even when nothing is currently changing, and the sum
reaching zero would not mean change had ended. The paper
does not give this definition; v2 adds it as a stated
definition, and the terminal claim is conditional on it.

Argument 1 (the activity formula is conceptual, not
arithmetic). Actions and events are not quantities that can
literally be added to each other, and no counting rule for them
is offered anywhere in the paper. In the model, each universe's
activity enters as a single dimensionless level, one number per
universe, and the arithmetic runs on those levels. How the
happenings inside a real universe would aggregate into such a
level is not specified. The paper names that gap rather than
hiding it, and this file keeps it named. The formula defines
the concept. The levels carry the concept in the arithmetic.
The bridge between the two is unfinished business.

Definition 3 (support). The support of universe i is

S_i = A_i + f times the sum of A_j over every other universe j
+ the sum, over every neighbour j of i, of w_ij times A_j.

In words: a universe is held up by what happens inside it,
plus a little of what happens everywhere, plus more of what
happens next door. All three terms flow automatically: no
universe chooses its contribution, none can withhold it while
it stands, and none can refuse a loss when a neighbour's term
vanishes. Every activity is nonnegative: A_i is at least 0,
because happenings can fail to occur but cannot occur
negatively.

Assumption 0 (the flat coupling is strictly positive, added
in v2). 0 < f <= 1. The symbol table in v1 allowed f in
[0, 1], which permits f = 0, and that breaks the theory. In
the bag of marbles architecture there are no local graph
connections, so every w_ij = 0. If f = 0 as well, then
S_i = A_i, every universe is independent, there is no global
support, no transfer of lost support, and no mechanism for a
collapse to reach another universe. That contradicts the
central connectedness claim. So f above 0 is an explicit
assumption, not a silent default. Call f a global coupling
coefficient, not a conserved share: the contributions are not
normalized across recipients, and support is not a physical
substance being transported, as the paper says. No
conservation rule is introduced here.

The two layers are the paper's own structure, chosen as both
at once. The flat layer: every universe supports every other,
each one carrying a share of the whole. The hierarchical layer:
the shares are not equal, larger and older universes carry more
of the load, and smaller and younger ones lean harder on the
rest. The two layers are not rivals.

Definition 4 (standing and falling). Universe i stands while
S_i is at least theta and D_i is at most tau_i. It falls when
either condition fails: its support drops below the line, or
its damage exceeds its structural tolerance. Theta is one line
for all, with no subscript, because there is only one of it.
Tau_i is each universe's own: how much destruction a universe
can carry is a fact about that universe, not a second shared
line. The paper names no value for any tolerance.

Open O1 (units and measurement). Even with the symbols, the
theory does not say in what units the load would be measured,
or by what instrument a universe's share could be read. That
part stays open, and the paper leaves it open rather than
filling it with vocabulary. The flat share f, the weights
w_ij, and the line theta are the theory's bookkeeping, not
measured quantities. Every number in the paper, including the
worked example in section 5, is chosen for illustration. The
claims rest on the relationships the notation fixes, above all
the group condition of section 4, not on the specific digits.

Definition 5 (damage). Damage D_i is the destruction a
universe carries from what happens inside it. Damage is not
activity. Activity is what happens inside a universe. Damage
is what the happening costs the universe that contains it.
Damage accumulates out of what happens inside the universe.
Within this sketch, damage does not decrease while a cascade
runs: nothing in the arithmetic heals a universe mid fall.
Whether damage can ever be recovered from, in quieter times
or by any process at all, is a question the sketch does not
answer, and a fuller account of damage, its accumulation and
any recovery, is future work, labelled as such in the paper.

Assumption 1 (frozen cascade, Model A, corrected in v2).
The trigger changes the system into its post trigger state
X_0, with fixed activities and damages. Once the first
universe falls, all remaining activity and damage values are
frozen until the cascade finishes. This replaces v1's
Assumption 1, which was self contradictory: it held
activities fixed during a cascade while also allowing damage
to rise and a surviving universe to wind down toward zero,
but the operator F_D(C) took only the fallen set C as input
and had nowhere to receive changing activity and damage
values. Under Model A the proofs in sections 3 and 4 work
as written. Model B, a dynamic cascade with explicit state
X_n = (C_n, A^(n), D^(n)) and an update on the whole state,
is a later extension, not part of this draft, and nothing
claimed below is claimed for it. The wind down is one of the
seven beginnings: a change in activity can trigger the first
fall, because it acts on X_0 before the cascade starts. Once
the chain starts, the rules are frozen.

## 2. The five architectures

The theory does not have one architecture. It holds five
candidate architectures at once, the way section 6 holds its
triggers: a ring, a spiral, a web, the dot event, or literally
a bag of marbles which are universes. None of them is
privileged, none of them is the theory's floor, and the theory
chooses none. The claims do not depend on which architecture
is true. Connectedness holds under every housing, because every
housing is a way of being connected. The sequential spread
holds under every housing, because in each of them a collapse
has somewhere to go next. The end of time, when the last
universe falls and no change remains, holds under every
housing.

The five signatures, in graph language, where a graph is a set
of points and the lines joining some of them:

- Ring: a cycle. Every universe is joined to exactly two
neighbours, and the joins close into one loop with no ends.
A simple cycle with two distinct neighbours per universe
needs at least three vertices, so the ring housing requires
N >= 3, corrected in v2 from v1's N >= 2. The two universe
case would need a special multigraph, which is not defined
here.
- Spiral: an open path. The universes are joined in one line,
and the two end universes have only one neighbour each, so
the ends are the thinnest supported places in the whole
arrangement. What the spiral would give is a shape with a far
stretch in it: a line where a break in the middle could strand
the stretch beyond it.
- Web: a general graph. Universes are the points, connections
are lines between them, with varying strengths. Support
travels the strands, and the spread travels the strands too.
- Dot event: graphs within graphs. Each universe is itself a
graph of dots, and each dot is a universe at the level below.
Space, on this picture, is not the container the dots sit in.
Space is what the network of dots looks like from inside it.
The nesting is not endless: it has a bottom, a level whose
dots do not open into further universes. The paper names no
smallest piece and does not describe that bottom level. It
says only that the tower is finite.
- Bag of marbles: the limiting case. A set of universes inside
a container, with no lines drawn at all. Its signature is
exactly that silence. Under this housing alone, the ending
answer is also literal: take the marbles out one by one, and
what is left is nothing.

Argument 2 (shape decides what is possible, support decides
what happens). No housing, by its shape alone, mechanically
forces an ending regardless of support. A shape can close a
road to survival, or leave a road open. But that road is one
the totality claims close for the real structure: a remnant
standing past a completed collapse would be a group of
universes holding itself up, and the group condition of
section 4 leaves no housing a remnant to stand in. Which
ending arrives runs through the support, the line, and the
totality claims, under every housing alike.

Argument 3 (reach is global, extra holding is local, Option
A, corrected in v2). There is a genuine conceptual conflict
in v1 that v1 did not resolve. The ring says a break leaves
no remnant path. The spiral allows a separated group to
survive. But the flat support layer connects every universe
to every other universe, including universes without a local
neighbour connection. Breaking a ring does not necessarily
disconnect anything: a universe on the opposite side of the
broken ring still receives its flat contribution. So the
distinctive survival advantage or disadvantage of the ring
and the spiral cannot be derived from the support equation
alone. This draft takes Option A: keep the global support
layer, and accept that the local architecture only changes
additional support, not global reach. The ring and the spiral
then have different local support patterns, but neither
guarantees a particular survival outcome. The ring's
distinctive claim is weakened accordingly: it offers
survival no architectural route only in the local layer, and
a remnant is ruled out, if it is ruled out at all, by the
group condition, not by the shape of the ring. Option B,
making global support depend on the network connections,
would make topology much more important, but it changes the
theory's current equation, and it is not taken here.

Open O2 (what a dot is). Inside the dot event housing only,
one question is carried open: what is a dot, a fundamental
piece of space, an individual event, or both at once? Del's
leaning is both, the same answer he gave for the structure of
the support, flat and hierarchical at once. A leaning is not
a settlement, and it applies inside this candidate only.

Open O3 (what the support is made of). The support's physical
substance is the theory's third open fork. Two of the five
housings, the web and the dot event, give the support a reading
in terms of connections: support is carried by connections,
the way a net holds by every knot and cord carrying part of
the load. Nothing is shipped along the connections, which is
why the sentence that support is not a substance shipped
between universes still stands. The load is the holding
itself. Around the ring, the support runs neighbour to
neighbour along the loop. Along the spiral, it runs along the
winding, thinning toward the open end. Under the marbles, the
holding is the holding of the whole set by its members, with
no carrier named at all. Each housing gives the fork its own
candidate reading, and the fork stays open with the candidates
standing in it. A candidate is not a measurement, and no
candidate closes it.

Reported result 1 (neighbours, not evidence). The dot event
candidate has neighbours in real research, named as neighbours
only. Causal set theory treats spacetime as a set of discrete
events joined by causal relations (Bombelli, Lee, Meyer, and
Sorkin, 1987). Loop quantum gravity describes space as spin
networks, networks of nodes joined by links, with geometry
arising from the network (Rovelli and Smolin, 1995). Causal
dynamical triangulations builds spacetime out of discrete
geometric pieces (Ambjoern, Jurkiewicz, and Loll, 2004).
None of them says anything about universes holding each other
up, or about a collapse crossing from one universe to another.

## 3. The fall operator and the cascade

Definition 6 (post trigger state and starting fallen set,
added in v2). A beginning acts first, and the cascade starts
second. Let X_0 be the post trigger state: the activities and
damages of all universes after the beginning has done its
work and before any universe has fallen. Let C_0 be the
universes already failing in X_0, those with S_i(X_0) below
theta or D_i above tau_i. How each beginning maps to X_0 is
stated in section 6. In the worked example of section 5, the
disaster drops Universe 1's activity from 12 to 8, and
Universe 1 still stands at support 15, so it is not in C_0.
Universe 2's support in the same state is 13, below the line,
so C_0 = {2}: the quiet universe is the first to fall, with
its own activity untouched. If C_0 is empty, the cascade has
not started, and the theory says nothing yet about a first
fall. The cascade runs from C_0, not from the beginning
itself.

Definition 7 (fall closure, with damage). Let C be the set
of fallen universes. Set A_j = 0 for j in C. Activities and
damages of standing universes are frozen during the cascade,
by Assumption 1. Write S_i(C) for the support of i computed
from the standing set only. Then the fall closure is

F_D(C) = C union {i not in C: S_i(C) is below theta, or D_i
is above tau_i}.

This is an appendix addition. It corrects error E9 in the
repo file: the repo file's Definition 3 omitted damage,
although the paper's fall condition is support OR damage.
The corrected file uses F_D, with damage in the operator.

Definition 8 (sequential update, added in v2). F_D is a
closure operator: it identifies all universes that
eventually fall. It does not implement the one at a time rule
of the paper, because it adds every currently unstable
universe in one operation. The sequential step is separate:

F_{D,i}(C) = C union {i}, where i is one eligible universe
not already in C, eligible meaning S_i(C) below theta or
D_i above tau_i.

After each sequential step, support is recomputed before the
next universe is taken. With fixed parameters and nonnegative
support contributions, sequential updates and simultaneous
closure produce the same final fallen set, although their
intermediate states and timing differ: the closure jumps
straight to the fixed point, while the sequential rule walks
there one fall at a time, which is what the paper describes.
Definition 8 in v1, which said the recompute is global and
immediate and the falls are taken one at a time, is kept in
substance here and split into these two operators so the
mathematics says what the prose says.

Definition 9 (cascade). Starting from C_0, iterate
C_{n+1} = F_D(C_n), or equivalently take sequential steps
F_{D,i} until no eligible universe remains. The cascade
reaches a fixed point C_inf, the union of all C_n.

Math result 1 (monotonicity, appendix Lemma 1). If C is a
subset of C', then F_D(C) is a subset of F_D(C'). Proof: every
term in S_i(C') is at most the corresponding term in S_i(C),
because fallen universes contribute zero and the sums range
over fewer standing universes. So S_i(C') is at most S_i(C).
If S_i(C) is below theta, then S_i(C') is below theta. Damage
only adds falls, it never removes one, so the same holds with
damage included. This proof needs Assumption 1: with frozen
activities and damages, the only thing that changes as C
grows is the removal of contributions.

Math result 2 (finite steps and order independence, appendix
Lemmas 2 and 3). The fixed point is reached in at most N
steps, and the final fallen set is the least fixed point of
F_D above C_0. Each non final step adds at least one universe,
and V is finite. The final fallen set does not depend on the
order in which eligible universes are taken: F_D is monotone
on a finite lattice, so it has a unique least fixed point
above C_0, and any fair iteration reaches it. Losses only
accumulate, so no universe that would have fallen is rescued
by taking another first. This proves the paper's assertion
that any order that can start runs to the same end, which the
paper states but does not prove. The sequential operator
F_{D,i} and the closure F_D agree on the final set for the
same reason: every sequential path is a chain of subsets
climbing to the same least fixed point.

Argument 4 (the outside audit reading is not this model). A
formalization has been proposed by others, from the outside
audit rather than from Del: support read as a constraint on
the whole set at once, with thresholds deciding the order of
the falls and nothing travelling between universes. That
reading is a serious proposal. It is not Del's, and the paper
does not adopt it. In the notation adopted here, each
universe's support is built from its own activity and its
neighbours' contributions, a fall is caused by a contribution
actually being removed, and the spread genuinely travels along
the connections. The paper says so, and this file follows the
paper.

## 4. The group condition

Definition 10 (group support). For nonempty R in V and i in R,
S_i(R) is i's support computed from within the group alone,
counting only the contributions of the group's own members.
D_i is unchanged: damage is a property of the universe itself,
not of the group.

Definition 11 (group condition with damage, GC_D). For every
nonempty proper R in V, there exists i in R with S_i(R) below
theta or D_i above tau_i. In plain words: no group of
survivors, of any size, can sustain itself. Every remaining
bunch, a pair, a cluster, half the multiverse, contains its
own next fall. This is an appendix addition, corrected from
the repo file to include damage, per E9.

Math result 3 (GC_D suffices for total collapse from every
trigger, appendix Theorem 4). If GC_D holds, then for every
nonempty trigger C_0 short of V, the cascade reaches
C_inf = V. Proof: suppose the cascade stalls at C short of V.
Let R = V minus C, nonempty. Since C is a fixed point, every
i in R has S_i(C) at least theta and D_i at most tau_i. But
S_i(C) = S_i(R), because fallen universes contribute zero.
So S_i(R) is at least theta for all i in R, and no D_i is
above tau_i, contradicting GC_D. Note the notation correction
from the review: the surviving group's support is written
S_i(R), not S_i(C), because it is computed from within the
remaining group R.

Math result 4 (the boxed iff in the repo file was overstated,
E9). The repo file said, boxed: total collapse if and only if
GC holds at the post trigger state. That is wrong as written.
GC_D is necessary and sufficient for collapse from EVERY
nonempty proper trigger. For one specified trigger C_0, failure
of GC_D at an unreachable group does not show that the cascade
stalls. The exact condition for one fixed trigger is: collapse
to V holds exactly when no nonempty stable group is contained
in V minus C_0, where a group R is stable when every i in R
has S_i(R) at least theta and D_i at most tau_i. The corrected
file uses GC_D, with damage in the operator, and this file
keeps that correction. The paper itself states the group
condition in the stronger form, over every group, because it
claims it of the structure itself, for every trigger and every
first fall, and not only of one run. Converse proof, added in
v2: if GC_D fails, let R be a stable group, so every i in R
has S_i(R) at least theta and D_i at most tau_i. Trigger the
complement, C_0 = V minus R. The cascade can only remove
universes outside R, and the members of R keep exactly the
support S_i(R), so none of them ever falls. The stable group
survives, disproving total collapse from every trigger. So
GC_D is necessary for the every trigger claim, and sufficient
by Math result 3.

Definition 12 (alone below the line, corrected in v2).
Two versions, because v1's version was false once damage was
included, and the E9 fix was incomplete.

AL, support only: for every i in V, A_i is below theta. No
universe is self sufficient on activity alone. Standing is
always collective.

AL_D, damage adjusted: for every i in V, A_i is below theta
or D_i is above tau_i. A universe counts as not self
sufficient if either its own activity cannot hold it up or
its damage already exceeds its tolerance.

Math result 5 (GC_D implies AL_D, not AL, appendix Theorem 5
corrected in v2). v1 stated GC_D implies AL, and that is
false. Proof of the error, by counterexample, checked in the
review: take two universes, theta = 10, A_1 = 15, A_2 = 5.
Let Universe 1 exceed its damage tolerance, D_1 above tau_1,
while Universe 2 does not. For the singleton group {1}, the
damage condition is satisfied. For the singleton group {2},
its activity 5 is below the line. So GC_D holds. But AL does
not hold, because A_1 = 15 is above 10. The v1 proof applied
GC_D to R = {i} and read S_i({i}) = A_i below theta, dropping
the damage option. The corrected statement: GC_D implies
AL_D. Proof: apply GC_D to R = {i}. Then S_i({i}) = A_i is
below theta or D_i is above tau_i, which is exactly AL_D.
And if D_i is at most tau_i for every i, the damage option
never fires, and GC_D implies plain AL. So the original
meaning of AL, that every universe depends on external
support to remain standing, survives only under the extra
assumption that no universe is already over its damage
tolerance. That assumption is stated here, not smuggled in.

Math result 5a (AL does not imply GC_D, the stall). Take the
paper's own example: N = 3 in a ring, A_i = 9, theta = 10,
f = w = 0.1. Then S_i(V) = 9 + 0.1 times 18 + 0.1 times 18
= 12.6, at least 10, so all three stand, while A_i = 9 is
below 10. After one falls, each survivor has S_i = 9 + 0.9
+ 0.9 = 10.8, at least 10, so the pair sustains itself. GC_D
fails at R of size 2, and the cascade stalls with two
standing. Both numbers are checked live in section 12. This
is exactly the paper's worked stall, now a proof that AL is
insufficient. The pair {1, 3} in the worked example of
section 5 is the same phenomenon from the other side: in the
standing state, before the disaster, that pair sits at 17
and 16, both above the line, so the group condition fails in
the starting state. Claude brute forced the example and
confirmed this: the pair {1, 3} stands at the start, and the
condition holds only after the disaster.

Corollary 1 (appendix Corollary 5.1). Connectedness alone
does not imply total collapse. A connected graph can satisfy
AL and fail GC_D. Total collapse is a claim about the support
levels, not the topology. The paper says so plainly, because
the point has been pressed from outside and it is correct. In
an arbitrary network, a cascade can stall: universes each
strong enough to stand on their own activity, one falls, the
others lose a little support, none of them drops below the
line, and the chain stops with most of the multiverse still
standing. Connectedness gave that failure a route. It did not
guarantee the failure would travel it. If the real structure
were like that, this theory would be wrong at its centre, and
the concession belongs in the open, not in a footnote.

Math result 6 (slack and loss ordering, corrected for damage
in v2). Write s_i for a universe's slack, its support minus
the line, S_i minus theta: how far above the line it sits.
Slack is measured in the post trigger state X_0, before the
cascade losses begin, because that is the baseline the losses
are taken from. Write L_ij for what the fall of universe j
takes from universe i: the flat share of j's activity, and,
where j is a neighbour of i, the neighbour term with it,
(f + w_ij) times A_j, with w_ij read as zero where there is
no neighbour connection. Then a universe not already in the
starting fallen set falls exactly when

(D_i above tau_i) or (the sum of L_ij over j already fallen
is above s_i).

The inequality is strict, and the boundary case is worth
naming: if the losses a universe has taken exactly equal its
slack, its support sits exactly on the line, and it stands,
as Universe 3 stands at exactly 14 in Step 4 of the worked
example in section 5. A universe falls only when the losses
pass its slack, not when they merely reach it. v1 stated the
support part only, so its rule could not describe a fall by
damage, which needs no support loss at all. The damage
disjunct is the fix. Total collapse holds exactly when the
universes can be ordered, starting from the triggered ones,
so that each next universe's slack is eaten by the losses it
has already taken from the falls before it in the order, or
its damage already exceeds its tolerance.

Math result 6a (the line must outrun the size of the group,
added in v2). GC_D secretly depends on the number of
universes, and v1 did not say so. Any group's support
includes the flat share from its own members, so a large
group supports itself unless the line grows with it. The
paper treats theta as one fixed number, 14 in the worked
example, and states neither a shrinking f nor a scaling
theta. The bound is: if GC_D holds with damage doing no
work, then

theta > f times (A_total minus 2 times A_max),

where A_total is the sum of all activities and A_max is the
largest single activity. Proof: let m be a universe of
largest activity, and let R = V minus {m}. For each j in R,
S_j(R) is at least f times the sum of A_k over k in R other
than j, because A_j is at least 0 and the neighbour terms are
at least 0. That sum is smallest when j is the largest
member of R, and it is at least sum_R minus A_max, which is
A_total minus 2 times A_max. So every member of R has
S_j(R) at least f times (A_total minus 2 times A_max). If
theta were at or below that number, every member of R would
stand, and GC_D would fail at R. Hence GC_D needs theta
above it. Worked numbers, checked live: with f = 0.1 and
activity about 10 each, N = 100 gives theta above 98, and
N = 1,000,000 gives theta above 999,998, so a million
universes need a line near a million. The theory therefore
needs either f to shrink like 1/N or theta to scale with
total activity, and it states neither. That is a condition on
the theory, stated plainly here, not hidden. A random check
of my own, 3,000 random small cases with damage off and no
neighbour weights, found 2,114 cases where GC held and 0
violations of this bound. That is a spot check, not a proof:
the proof above is the proof, and the spot check only
confirms the arithmetic runs the way the proof says.

Argument 5 (the group condition is asserted of the real
structure, not proved). The theory's claim is that the real
structure is not like the stall example, because the reliance
in this theory is total. The universes unknowingly and
unwillingly rely on each other, and the reliance runs to the
whole, not to any part of it. The paper's images: a hive mind,
or a blanket, a weave of interconnectedness. If the blanket
gets ripped, it is all gone. There is no self sufficient thread
in a weave, because a thread is the weave, at that spot, and
cut out of it, it holds nothing up, not even itself. Stated
against the group condition, this image is the theory asserting
that the real structure satisfies GC_D at the moment of the
first fall: no subgroup of the weave is self sufficient either,
no cluster of threads holds itself up once it is cut out of the
whole, because the holding was never the cluster's to begin
with. That is a claim about the real structure, stated in the
author's images. It is not a proof, and the paper does not
present it as one. So the theory's empirical content is the
assertion that the real multiverse satisfies GC_D at the moment
of the first fall. That is a claim about the world, not a
theorem of graph theory.

Argument 6 (the condition is indexed to the post trigger
state, and must be checked per trigger). The group condition
is a property of a structure in a state, not a permanent label
a structure wears. As activities change, a structure can move
into satisfying the condition, or out of it. The worked
example in section 5 runs on a structure that crosses that
line: in its standing state the condition fails, because had
Universe 2 fallen first, the pair left standing, Universes 1
and 3 at 17 and 16, could have held itself up. The disaster
inside Universe 1 changes the activities, and in the wounded
structure no group can stand. Same universes, same
connections, different state, different verdict. The seven
beginnings of section 6 are not interchangeable in what they
do to the structure before the first fall, so the condition
must be established separately after each trigger: trigger j
leads to a post trigger state X_j, and GC_D(X_j) must hold for
every beginning j. The theory asserts, at full strength
across exactly that difference, that whichever beginning
starts the chain, the state it leaves behind satisfies GC_D
at the moment of the first fall. That is asserted of the real
structure. It is not derived from the beginnings, and no list
of beginnings could derive it. What the theory has proved is
the consequence of the group condition. It has not proved
that the physical universe satisfies the group condition.
That is where the theory's central empirical burden remains.

## 5. The worked example, run by hand

The paper works one example by hand, on the smallest cast that
can show it, with every number small enough to check by hand.
Del worked it by hand when the equation was being settled, and
the steps below are that run, unchanged. All steps are checked
live in section 12.

The cast is three universes in a ring, so each universe's
neighbours are the other two. Their activities are A_1 = 12,
A_2 = 4, and A_3 = 10. The line is the same for all three,
theta = 14. For this small ring the support rule is the simple
form: because every universe here is every other universe's
neighbour, each universe's support is its own activity plus
half of the other two's activity added together, S = own A +
(the other two's A together) / 2. In the language of the
general formula, the flat share f and the neighbour weight w
combine here into that single half, f + w = 1/2, because in
this ring every other universe is also a neighbour. The example
therefore runs both layers of the general formula at once,
folded into one number.

Step 1, standing. Universe 1: 12 + (4 + 10) / 2 = 19.
Universe 2: 4 + (12 + 10) / 2 = 15. Universe 3:
10 + (12 + 4) / 2 = 18. All three are at or above the line at
14, so all three stand: 19, 15, 18. Universe 2, the quiet one,
stands with a single point to spare, and 11 of its 15 is the
other two pitching in. One thing in this standing position is
worth marking, because the group condition turns on it:
Universes 1 and 3, taken as a pair on their own, would sit at
17 and 16 (12 + 10/2, and 10 + 12/2), both above the line at
14, so that pair could have held itself up, and it is the
disaster of the next step that moves this structure into the
condition where no group can stand.

Step 2, a disaster inside Universe 1. Something happens in
Universe 1, and its activity drops from 12 to 8. Nothing
changes anywhere else. Universe 1's support is now
8 + (4 + 10) / 2 = 15. It survives its own disaster, standing
with one point to spare: wounded, and falling through, but up.
In the language of section 3, this is the post trigger state
X_0. The starting fallen set is C_0 = {2}, because Universe 2
already fails in X_0, while Universe 1 does not.

Step 3, the quiet universe falls. Nothing has happened in
Universe 2; its activity is still 4. But its support is
recomputed with Universe 1 weakened: 4 + (8 + 10) / 2 = 13.
Thirteen is below the line. Universe 2 falls, the first to
fall, with its own activity untouched. It lost two points of
incoming support, and it only had one to spare.

Step 4, the wounded universe falls. Universe 2's activity is
now 0. Universe 1's support is 8 + (0 + 10) / 2 = 13. Below
the line. Universe 1 falls, finished not by its own disaster,
which it survived, but by the quiet universe's fall landing on
it while it was already falling. At this same moment Universe 3
stands at exactly 14, on the line: 10 + (8 + 0) / 2 = 14.

Step 5, the last universe falls alone. Universe 3's activity
is still 10, never touched. Its support is 10 + (0 + 0) / 2
= 10. Below the line. Universe 3 falls with everything it had
still intact, because alone is below the line: its own activity
was never enough to stand on without the others pitching in.

Step 6, the terminal condition. Total activity is now
0 + 0 + 0 = 0. No universe stands, nothing is happening
anywhere, no change remains, and there is nothing left in
which time can be labeled or counted. The chain has run to
A_total = 0, the last line of the arithmetic. And the order of
the falls, the quiet one first, the wounded one second, the
untouched one last, is the win win in numbers: the ending
reached every universe by a different road.

Worked example result (step sizes grow in this example,
demoted from Math result 7 in v1). The steps of the cascade
can be sized in the theory's own currency. Write delta A_k for
the size of the k-th step: the activity removed by the k-th
fall, the whole activity of the universe that falls at that
step, leaving the total at once. In the example, the three
falls remove 4, then 8, then 10. The steps grow. That is a
fact about this example, not a theorem about every cascade.
A quiet universe with strong neighbour weights can fall late,
and a universe can have high activity and still fall first if
it is damaged beyond its tolerance, so no general rule in the
equations requires the activities of successively falling
universes to increase. The paper itself is honest about this
distinction: it says the steps grow in the example and claims
no rule, by constant factor or otherwise, that they shrink.
The step sizes are not durations. They are not any one
universe's local time, and they are not a meta time standing
over the whole, which this theory does not adopt. The index k
is the order of the falls themselves: the steps are counted
along the sequence of collapses, a derived ordering.

Argument 7 (tempo picture versus step arithmetic, unreconciled).
Del's early picture of the falls had them doubling, two, four,
eight, and his picture of the spread is slow, thousands of
years of slow hell, lived through by whatever is inside the
universes it passes through, and speeding up as it goes. The
arithmetic of the cascade's steps leans the other way, toward
growing steps, and the paper keeps the speeding up only as a
labeled hypothesis about time, because the two are not
reconciled in the paper. The arithmetic leans toward growing
steps. The picture claims shrinking gaps in time. Neither is a
consequence of the other, and the paper does not pretend the
two have been made to agree. The theory's claims do not depend
on either. With N finite, the chain completes because the set
of universes runs out, however the steps behave and however
the gaps in time fall.

Argument 8 (the losses stack). A universe's support drains
from two directions at once: from inside, when its own
activity drops, and from outside, when a neighbour falls and
that neighbour's contribution vanishes. Either drain alone can
take a universe under the line, and the two landing together
take it under faster. A universe can be hard to kill from
inside, surviving a disaster that would end a weaker universe,
and still be finished by a neighbour's fall arriving while it
is already falling. And a universe that loses everything
flowing into it learns the coldest version of the rule: alone
is below the line. Its own activity, untouched, may never have
been enough to stand on by itself. It was standing on the
others, and when the others are gone it falls with everything
it had still intact.

## 6. Damage, the seven beginnings, and how each one maps to a starting state

Math result 7 (damage can trigger what support alone would
not, appendix Proposition 6). Damage can trigger a cascade
that support alone would not, because it removes a universe
whose activity was holding others above theta. The cascade then
proceeds by Math result 3 if GC_D holds at the post damage
state. The paper's seventh beginning, one event too big, is
this mechanism. It is not a separate theory: it is an
alternative trigger for the same operator F_D. On the support
formula alone, a sufficiently large event would read as
strength, because more happening is more activity. Through
damage it reads as what it is: a universe destroyed by an
excess of happening inside it, broken around an event too large
for it to contain.

The seven beginnings, held all at once, none ranked, none
treated as the real trigger with the rest as decoration. The
theory's claim begins after any of them. Whatever the first
cause turns out to be, the connectedness is what carries it,
and the assertion of section 4 covers every beginning alike.
Each beginning maps to the post trigger state X_0 in its own
way, and the mapping is stated here because v1 did not state
it. An activity drop trigger, like the disaster in the worked
example, lowers one universe's A_i in X_0 and leaves the
rest untouched; the starting fallen set C_0 is then the
universes already below the line in that state, which may or
may not include the universe that was hit. A damage trigger,
like one event too big, raises one universe's D_i above tau_i
in X_0, putting that universe in C_0 directly. A wind down
lowers a universe's A_i toward zero in X_0; that universe
contributes nothing once it reaches zero, but it stands only
on what flows in from the others, and it falls when that is
no longer enough, so it may or may not be in C_0. An
intrusion or a merger can touch several universes at once in
X_0, changing several activities or damages together. A vacuum
flip or a galactic implosion rewrites one universe's state in
X_0. In every case, what matters for the cascade is X_0 and
C_0, not the story of the beginning, and GC_D must hold at
X_0, per Argument 6.

1. Insides failing: a universe's own workings break down from
within, with nothing arriving from anywhere.
2. Intrusion: someone or something from another universe
entering a universe not their own. Del thinks of it as the
Miles Morales case: in Spider-Man: Into the Spider-Verse, a
person in a universe not their own glitches, and a universe
can come apart around the intrusion, almost like a bug in a
system never built to contain them. Del states plainly that
this theory is not based on that film. The resemblance is his
observation, recorded as his. It does not have to be a being.
Anything crossing that does not belong could serve: matter
with the wrong properties, energy the receiving universe
cannot absorb, information from a causal web that is not its
own. On the dot event housing, an intrusion can also be a
connection forming between two networks where no connection
belonged: one universe's dots tied, even briefly, into
another universe's grid. The bug, on this reading, is not a
thing out of place but a link out of place.
3. Merger: two universes coming together and collapsing as
they meet. No visitor, no crossing, no fault. Two parts of
the connected whole fail at their shared boundary, and the
failure is the first collapse the chain needs. This is the
beginning the Cosmic Chain Reaction draft uses: two universes
merge, they collapse, and the collapse spreads.
4. Galactic implosion: all the galaxies in a universe,
combined, cause the universe to implode, their collective
weight pulling it in on itself. This beginning is Del's own
addition to the list, and it is the one place where a
universe's inventory ends it: not one galaxy, and not galaxies
merely existing, but all of them together, as an event. It is
not the Big Crunch of established cosmology: there, whether a
universe recollapses turns on global expansion dynamics,
energy density, spatial curvature, and the behavior of dark
energy, not on the accumulated gravitational weight of its
galaxies.
5. The flip: a patch of the universe drops into a lower vacuum
state, and the patch spreads, eating the universe from inside.
This is vacuum decay, published physics, in which a bubble of
true vacuum forms and expands and destroys everything it
reaches. In the published version that chain reaction ends one
universe and stops there, because the published version assumes
the universe is alone. In this theory it would not stop there,
because the universe is not alone. The flip is a first domino
that knocks itself over.
6. The wind down: nothing dramatic at all. A universe slowly
runs out of happenings until its activity drains to zero on its
own. At zero it has stopped contributing, and it stands only
on what flows in from the others, and falls when that is no
longer enough to hold it above the line. The quiet death.
Contribution ends at zero activity. Collapse ends at failed
support. The theory keeps the two moments separate.
7. One event too big: a single action or event whose
consequences are larger than the universe containing them, so
the universe breaks around it. This beginning works through
the damage condition, not through the support formula.

A neighbour's fall is not an eighth beginning, and it does not
belong on the list. It is not a beginning at all. It is the
carrying: the mechanism of sections 3 and 4 by which any of
these seven, having ended one universe, reaches all the rest.

Reported result 2 (vacuum decay and bubble collisions, the
nearest neighbours). A universe destroying itself from inside,
as a chain reaction, is established physics. Coleman and De
Luccia founded the formalism of vacuum decay in 1980: a bubble
of a lower vacuum state forms and expands, and destroys
everything it reaches. Katie Mack describes the process
publicly in chain reaction terms. That is a real chain reaction.
It ends one universe. In the published work it does not jump
to the next one, because the published work does not connect
the universes. The jump is where this theory begins. Universes
as bubbles in a shared parent vacuum, and bubbles colliding
with each other, are also published. Garriga, Guth, and
Vilenkin's 2007 paper on eternal inflation and bubble
collisions is a canonical statement of that picture. It does
not propose that collisions destroy bubbles or that
destruction cascades from bubble to bubble. Freivogel,
Horowitz, and Shenker, also in 2007, found that a collapsing
bubble can eat part of a neighbouring bubble's future in a
collision, the closest published case of one bubble's end
reaching into another. It does not propagate onward. Wei, Guo,
and Fan, in 2026, showed that where a field faces several
vacua in a row, a flyover transition can form double layered
vacuum bubbles, and they followed those layered bubbles through
their collisions in lattice simulations: a transition giving
rise to a further transition layered inside it, again inside
one universe's physics.

Reported result 3 (interacting universes and interdependent
networks, prior art for the parts, not the assembly).
Alonso-Serrano, Bastos, Bertolami, and Robles-Perez modelled
interacting universes in 2013, including a chain of universes
with collective behavior, and they posed a single meta cosmic
time standing over the whole multiverse. In their work the
interaction shifts values between universes, one universe's
cosmological constant moving at another's expense. No
universe's existence depends on the others, and nothing
collapses. Robles-Perez and coauthors extended the same
framework to vacuum decay in an interacting multiverse in
2016. Interaction between universes, then, is prior art.
Interdependence as a condition of existence, universes holding
each other up and falling when the support is withdrawn, was
not found in that literature. The mathematics of the holding up
and the falling is published in a different field entirely.
Buldyrev, Parshani, Paul, Stanley, and Havlin showed in Nature
in 2010 that in interdependent networks, where the parts of one
network depend on the parts of another, the failure of a small
fraction of the parts can cascade recursively until the whole
system fragments. Things holding each other up, a failure
removing support, the removal causing the next failure: that
mechanism is theirs, proven for networks. This theory is that
mechanism with universes as the parts. The mechanism is prior
art. Its application to universes was not found by the sweep.

## 7. The chain as a probability: q, rewritten

Definition 13 (chain probability q, idealized model only).
Let q be the chance the next universe collapses given the
previous collapse, in [0, 1]. This is a NEW variable, not in
the paper and not in Del's Cosmic Chain Reaction draft. It
makes the chain testable as a probability, not just as a yes
or no. It is a proposal for Del to confirm, not settled.
Del's draft says, in his confirmed formal wording: "Two
universes merge. They collapse. Time ends for those
universes. The collapse spreads to the next universe, like a
telephone game. That universe collapses, but in its own way.
The collapse spreads to the next. It continues, one at a
time, until all universes collapse. Time ends when the last
universe collapses, because no change remains." In the q
language, that wording is q = 1: each collision causes the
next end, with certainty.

Math result 8 (the idealized single successor model). If the
steps are independent with the same q, then

Pr(all N collapse given a trigger) = q to the power (N minus 1).

The exponent is N minus 1, not N, because the trigger is the
first collapse, and N minus 1 further collapses are needed to
finish the set. The arithmetic is correct, and the worked
numbers are kept, all checked live in section 12:

- q = 0.99, N = 100: 0.99 to the 99th = 0.3697, about 37
percent.
- q = 0.9, N = 100: 0.9 to the 99th = 0.0000295, about
0.003 percent.
- q = 0.999, N = 100: 0.999 to the 99th = 0.9057, about
91 percent.
- q = 0.999, N = 1000: 0.999 to the 999th = 0.3681, about
37 percent.
- q = 0.99, N = 1000: 0.99 to the 999th = 0.0000436, about
0.004 percent.

But this model contradicts the theory it sits in, and v1 did
not say so. The cascade in sections 3 and 4 is deterministic
given the post trigger state: whether the next universe falls
is fixed by GC_D and the support levels, not drawn fresh at
each step. The group condition is one structural property of
the whole structure, so the steps are perfectly correlated,
not independent coin flips. The probability of total collapse
is then roughly the chance the condition holds, and it does
not decay with N. The "sharp point" of v1, that q = 0.99 and
N = 100 gives only 37 percent, is an artifact of assuming
independence. It is arithmetic of the idealized model, not a
property of the support model. The q numbers are kept in
this file as the idealized model's numbers, labelled as such,
and the chain mechanism itself is already published: Chain
Inflation (Freese and Spolyar, 2005), vacuum decay as a chain
reaction, and the Unwinding Inflation cascade. No paper was
found using it as a multiverse wide sequential end of all
bubbles ending time itself. Not found is not proof of
originality, and the combined form is not verified as
original.

Math result 9 (expected completed steps, corrected in v2).
v1 said the expected number of steps to end is N minus 1 if
q = 1, longer if q is less than 1, and infinite in
expectation if the chain can stall. That is wrong. A stall
ends the chain, so the expected number of completed steps is
smaller than N minus 1, not larger. Under the idealized
model, where a failed transition permanently stalls the
chain, the expected number of successful transitions after
the initial trigger is

E[K] = q + q^2 + ... + q^(N-1) = q times (1 minus q^(N-1))
divided by (1 minus q).

For q = 0.99 and N = 100, E[K] = 62.4, checked live, not
more than 99. For q = 0.9 and N = 100, E[K] = 9.0. The
unconditional expected time to successful completion is
infinite whenever q is below 1, because completion has a
nonzero probability of never occurring, which is a different
statement from the expected number of completed steps, and
v1 confused the two. If instead failed transitions are
retried until successful, the expected number of attempts is
(N minus 1) divided by q, which for q = 0.99 and N = 100 is
100.0. Those are two different models, and this file states
which one it is using: the stall model for E[K], the retry
model for attempts. Neither is the support model of sections
3 and 4, in which there is no retry and no coin flip, only
the group condition holding or failing.

Open O4 (q is unmeasured and unmeasurable from inside one
bubble). Q is the chance the next universe collapses given the
previous one, and we live inside one universe. No measurement
from inside can fix q. Tau_step, the time for step i,
v_expansion, and d are all unmeasured too. The q
formalization turns the chain from a yes or no into a
probability, but it does not make that probability measurable.
And under the deterministic reading of this section, q is not
even the right variable: the thing to measure would be
whether GC_D holds, which is a property of the structure,
not a per step chance.

## 8. Outside the model: expansion, births, and the pipeline

Three arguments from v1 imported a propagation picture that
the model excludes, and they are moved here, outside the
model, because the model has no distance, no signal speed,
no changing population, and no pipeline position. Loss is
global and instant under Definition 8, the falling order is
set by slack under Math result 6, and N and the activities
are fixed under Assumption 1.

Argument 9 (chain versus expansion, dimensional comparison
only). The chain must beat expansion to reach all bubbles.
In step terms: tau_step is less than d over v_expansion,
where d is the distance to the next bubble and v_expansion is
the speed space grows between bubbles. The dimensions are
correct: distance divided by distance over time is time. But
the physical interpretation is incomplete. The model does not
say whether d is the current separation or the distance to a
future collision, what reference frame defines the expansion
velocity, whether the chain itself has a propagation speed,
or how the gap changes while the chain propagates. There is
no single universal expansion speed between all bubbles that
can simply be inserted into this equation without a more
detailed model. So this is a dimensional comparison, a
proposed physical condition, not a derived cosmological
result. The closest published case, Kleban, Cosmic Bubble
Collisions, has bubbles merging into an ever growing cluster,
and expansion beating the chain is normal there, so the chain
must beat expansion to reach all bubbles. Tau_step,
v_expansion, and d are all unmeasured.

Argument 10 (birth versus death, optional extension only).
Let b_k be new universes made at step k. v1 said: if b is at
least 1 on average, the count never reaches zero. That is
false. An average of at least one does not guarantee that the
number of universes never reaches zero. A collapsing universe
could produce zero new universes with probability 50 percent
and two new universes with probability 50 percent: the
expected number is 1, yet there is a 50 percent chance that
the collapse produces zero new universes. Average
reproduction and guaranteed survival are different concepts.
If the rule is deterministic, state it as b_k at least 1 at
every step, which would prevent the population from
decreasing under the simple birth and death counting rule.
If births are stochastic, a real branching process model is
needed, including the distribution of offspring, not just
the average. There is a further consistency problem: V is
defined as a fixed finite set, but introducing new universes
changes the size of that set, and the q formula of section 7
also assumes a fixed population with no new universes. So
the finite population model is kept as the main theory, and
b is moved into an optional extension until a properly
defined dynamic population model exists. The draft condition
that b is less than 1 on average is not retained as a
theorem: it is the wrong form for the claim it was meant to
carry.

Argument 11 (we may already be downstream, outside the
model). The paper says in its conclusion that a reaction set
off somewhere else could reach us down a pipeline we did not
build and cannot see, and that our position in the sequence
is unknown. That is the paper's prose, and it is kept here as
the paper's statement. But as a claim inside the model it does
not fit: loss is global and instant, there is no distance for
a collapse to travel, no signal speed, and no pipeline
position to be downstream in. Our place in the order of falls
depends on our slack, under Math result 6, not on how far we
sit from a trigger. So the downstream picture is marked
outside the model: it is a way of talking about the
possibility, not something the support equations give a
position in. The theory does not predict that a collapse has
already started elsewhere. It says the pipeline makes it
possible, and that no universe in the pipeline gets to know
its position in advance, and that sentence belongs to the
paper's prose, not to the arithmetic.

## 9. The terminal condition and the end of time

Definition 14 (terminal condition). Add the activities into
one total, A_total, the sum of A_i over all the universes.
While A_total is above zero, something somewhere is still
happening. The cascade ends when every universe has fallen and
every A_i is zero, which is to say when A_total = 0. At that
point no change remains anywhere, and there is nothing left in
which time can be labeled or counted. Because every activity
in the sum is nonnegative, the total can stand at zero only
when every single activity is zero: no positive happening is
cancelled by a negative one, because there are no negative
ones. With Definition 2a, A_i(t) = 0 exactly when no change
is occurring in universe i, this sum reaching zero means no
change remains, which is what the terminal claim needs.

Assumption 2 (time is change). Time exists at t if and only if
some change occurs at t. This is the paper's premise, stated as
a premise, not a measurement. It is Mach's position, and Julian
Barbour built a research program on it in The End of Time in
1999. The premise is theirs and must be credited to them. The
deployment is Del's, and the difference is real: Barbour holds
that time never fundamentally exists at all. This theory holds
that time exists while change exists, inside real universes,
and ends, as a terminal event, when the last universe falls
and no change remains. Same premise, opposite posture toward
it: his time was never there, Del's is there until it is taken.

Math result 10 (terminal claim, conditional on Assumption 2).
If C_inf = V at time T*, then for t greater than T*, no change
remains, and by Assumption 2, no time. One distinction should
be kept visible at exactly this point. The equation A_total = 0,
by itself, ends only the model's activity: every A_i at zero,
nothing happening anywhere in the arithmetic. That time, space,
energy, and numbers end at the same point is this theory's
further claim, and it does not come out of the sum. It rests on
section 8 of the paper, the marbles answer about where those
properties live, inside the marbles and nowhere else, so that
when the last marble goes, they have nowhere left to be. What
that state is, in words rather than symbols, is the paper's
answer: not an empty container and not darkness, but absolute
nothing, because time, space, energy, and numbers were
properties of the universes, and they leave with the universes.
The equation adds nothing to that answer. It marks the exact
point where the answer applies.

Definition 15 (last fall time). T* = sup{t: some i in V is
standing at t}, the supremum of the times at which some
universe still stands, taken in the real numbers, with the
extended real line as the ambient domain. A supremum is
guaranteed to exist in the real numbers with the extended
real line, but not in every arbitrary ordered set, so the
domain is stated here. This is an appendix addition from the
repo file, and it is the right definition, because a maximum
may not exist. See Open O5.

Math result 11 (T* is finite when the cascade is total, with
a tempo assumption). If the cascade is total and the trigger
occurs at finite time, then T* is finite, provided each step
takes finite time. Math result 2 gives a finite number of
steps, at most N. Each step taking finite time is an
assumption, not a result: the paper does not fix the tempo,
and section 5 leaves the speed unfixed. Without it, a finite
number of steps could still take unbounded time.

Open O5 (the End Variable: max versus sup, three cases, and
why two of them are vacuous inside this theory). Del raised
this himself on 2026-11-30: if all universes end, there is no
more time and no species to make time, and the same for
numbers, no species to make a number. He said he never
accounted for the variable of a universe ending, and then the
rest doing so too. In the Two Infinites formalization this was
written as T_last = max over i of t_end_i. That formula
assumes a maximum exists, and it does not always exist. Three
cases must be investigated separately. This is the same fork
as the CU contradiction, seen from the other side: Newton's
empty time survives the last change, Leibniz's relational
time does not.

Case 1: a finite maximum exists and is attained by an actual
last ending. Then T_last is the time of that last ending, and
the question is: does T continue after T_last with no clocks
reading it, or does T end at T_last.

Case 2: end times approach a finite supremum without any last
ending. Example: t_end_i = 1 minus 1/i. The supremum is 1.
Checked live: 1 minus 1/1000 = 0.999, and the values climb
toward 1 without ever reaching it. There is no last ending,
and the supremum is an upper bound, not the time of an actual
last event.

Case 3: end times are unbounded, so no finite last ending
exists. Example: t_end_i = i, that is 1, 2, 3, and on. Every
universe ends at a finite time, yet there is no last end. So
"all end, therefore a last end, therefore empty time or time
ends" does not follow. With infinitely many universes, each
ending at a finite time, every universe ends yet there is no
last end.

Inside this theory, cases 2 and 3 are vacuous, and v1 did
not say so. With N finite there are finitely many end times,
so a maximum exists and T* is simply the last fall. Cases 2
and 3 need infinitely many universes, which is exactly
Falsifier 4, the infinite multiverse. So R5, and the "sup, not
max" choice, only matter for Theory 5's possibly infinite
multiverse, not for this theory on its own terms. The three
cases are kept here because the End Variable is a cross
theory question, and because the contradiction in section 10
is stated across both theories. Inside CU alone, the answer
is case 1.

Argument 12 (finitude is a demand, and it costs). The chain
can only finish if there is a last universe. If the number of
universes were infinite, the collapse would never complete:
always another universe still standing, always more change,
always time. The ending this paper describes, time itself
ending as an event, is reachable only in a finite multiverse.
So the theory requires finitude, and Del owns that as a
departure. The standard framework this theory borrows its
bubbles from, eternal inflation, runs the other way: its parent
vacuum keeps producing bubbles without end, and its population
is infinite. The theory takes the bubbles and refuses the
infinity. That is a commitment of the theory, and a reader who
accepts the standard framework whole will reject this theory
at exactly this line. The theory accepts that cost. A chain
reaction that ends everything cannot be built on an everything
that never ends.

## 10. The contradiction with Only Two Infinites

This section is the most important in the file. Read it
before anything else is published from either paper.

Definition 16 (the two claims). Connected Universes, Theory 7,
asserts CU: when the last universe falls, no change remains,
and time ends. Only Two Infinites, Theory 5, asserts TT: time
has no final moment, and under the rebuilt definition in
Formalization 02 of Theory 5, TT means future elapsed proper
time is unbounded, End_dur(T).

Math result 12 (the contradiction, restated with duration).
CU implies not TT, under the duration reading. If time ends by
approaching a bound T* without including it, T has no maximal
element, so a proof using only no maximal element finds no
contradiction. The contradiction only holds if TT means
unbounded duration. Under the duration reading it does hold:
CU says future proper time is bounded by the last fall, TT says
it is unbounded. That is the contradiction, and it is real.
The fall operator, the lemmas, and the group condition used to
prove the cascade in sections 3 and 4 are appendix additions,
not symbols in either paper, and they are not needed for this
result: the contradiction is between the two papers' plain
claims, and it holds whatever the cascade details are, once TT
is read as unbounded duration.

Argument 13 (the contradiction needs a clock the paper says
it does not have, added in v2). T*, t_end_i, and tau_step all
assume one time axis shared by all universes. But this
theory's own step arithmetic says it adopts no meta time, and
the paper criticizes a single meta cosmic time in
Alonso-Serrano. So the very variables the contradiction is
stated in are variables this theory says it does not have.
The real source of the clash is not the clock. It is the
theory of time each paper adopts. CU's Assumption 2 is
Mach's "time is change": time exists exactly where change
exists, and ends when change ends. Theory 5 takes Newton's
absolute time: duration persists whether motions are swift,
slow, or none at all, and clocks measure time rather than
manufacturing it. Those are two different theories of what
time is, and the contradiction is their collision. CU already
avoids a numbers clash by restricting its claim to counted
numbers inside universes, not abstract numbers: time, space,
energy, and numbers end, in CU's words, as properties of the
marbles, leaving with the marbles. The same carve out for
time, time as counted change, ending after N steps, is the
repair, and it is really R1 or R3 below, not a new repair.
The cleanest statement is that the two papers need one
theory of time. Until Del states which theory of time the
collection uses, the contradiction is not only between two
sentences. It is between two premises, and no repair that
only touches the sentences will settle it.

Reported result 4 (Del's own v3 note). Del added a note to
Only Two Infinites v3, section "A note on my own work", after
publication. His exact words, quoted from the paper: "In Del's
Theory of Connected Universes: The End of Everything (Zenodo,
DOI 10.5281/zenodo.24698397), I argue that when the last
universe falls, no change remains and time itself ends. That
is a final moment for time, the very thing this paper's
falsification conditions name: show that time has a final
moment, and my second infinity falls. So the two theories
cannot both be right. If the Connected Universes theory is
true, this theory is disproven: time was finite all along,
boxed in by an end it had not reached yet, and the list of
true infinities closes at one. I leave both papers standing as
written, with the contradiction on the record between them,
where anyone can see it." The Connected Universes paper itself
never mentions Only Two Infinites. The contradiction is on the
record in one direction only, in this paper's note. Even if CU
establishes that time ends at a finite upper bound, that does
not automatically establish that the bound is an attained
final moment inside the temporal domain: time could approach
a boundary without including it. That does not rescue the
unbounded duration claim of Only Two Infinites, but it
matters when describing whether there is literally a last
temporal instant, and the T* treatment in section 9 keeps
that distinction available.

Open O6 (the repairs, Del still has to choose). Five repairs
are listed here. None is adopted. Del needs to choose one, or
state a sixth. Until he does, both papers stand as written,
with the contradiction on the record, and neither theory can
be deposited as part of a consistent set with the other.

R1, local time. CU's "time ends" is the time of the
multiverse's contents, not a global parameter. TT is about
the global parameter. Then both can be true, but CU's phrase
"absolute nothing" must be weakened. Cost: CU loses its
strongest sentence.

R2, conditional cascade. CU describes what happens if a first
collapse occurs; TT describes the actual universe. If no
collapse occurs, no contradiction. CU should mark the cascade
as conditional. Prior work judged R2 the cleanest, because CU
is already trigger agnostic and requires a first collapse.
That judgement is recorded here, not adopted, and its cost is
now stated plainly: if CU becomes "if a first collapse occurs,
time ends", combined with "time never ends" you get "no first
collapse occurs". Connected Universes then says nothing about
our universe. R2 is not free. It costs that theory its content
about the actual world.

R3, emergent time. If time is emergent from change, CU's
ending is the end of the emergent temporal order, not a final
moment in a prior time. TT's subject is then different.
Cost: TT's time and CU's time are no longer the same thing,
and both papers would need to say which time they mean.

R4, withdraw one. One paper drops its unrestricted claim.
Either TT restricts its claim to the actual universe's
future, or CU restricts its claim to the multiverse's
contents. Cost: one of the two theories gives up a sentence
it currently states without qualification.

R5, finite or bounded ends, added in the Two Infinites
formalization. Connected Universes needs finitely many
universes, or bounded end times, for a last end to exist at
all. See Open O5. If there are infinitely many universes with
unbounded end times, there is no last end, and the cascade
never finishes in the sense CU needs. Cost: R5 restricts CU
to a finite multiverse or a bounded end time set, and that
clashes with the eternal inflation section of Theory 5, in
which pocket universes are produced without end. Del would
have to say which picture of the multiverse he is using in
each paper. Inside CU alone, R5 is vacuous, per Open O5: N
is finite here, so a maximum always exists, and R5 only
matters for Theory 5's possibly infinite multiverse.

This file does not pick one for Del. Do not publish both papers
without resolving this. A reader who finds the contradiction
will treat it as a defect in both. Del's own note is honest,
but honesty about an inconsistency is not the same as fixing
it. And per Argument 13, the choice Del has to make is not
only between repairs. It is between theories of time: Mach's
time as change, which CU assumes, and Newton's absolute time,
which Theory 5 assumes. The repairs are ways of stating that
choice. The choice itself is the work.

## 11. Falsification conditions, formalized

From the paper's section 10, formalized. A theory that nothing
could count against is not saying anything, so here is what
would count against this one. Items 1 to 5 are from the paper.
Items 6 and 7 are additions, labelled as additions, because v1
presented them as from the paper and they are not.

1. From the paper. GC_D fails in the real structure. A self
sustaining proper subgroup exists at the first fall: a group
of universes shown to hold itself up after a collapse
elsewhere, its members' supports computed from within the
group alone standing at or above the line once the cascade
has run its course. That counts against the theory itself,
not against one housing or one reading of it, under any
housing: ring, spiral, web, dot event, or marbles. A surviving
remnant past a completed collapse is the plainest form of it,
since a remnant is a group that held itself up. The theory's
centre is exposed here on purpose.
2. From the paper. Disconnectedness. A demonstration that
universes are necessarily causally isolated: that no universe
can stand in any connection to any other, that events in one
universe cannot in principle register in another. Shown as a
matter of principle, it would falsify connectedness itself,
not merely one housing of it. In the terms of section 1, that
is a universe, or a group of universes, coupled to nothing:
the flat share zero for it, and no contribution arriving by
any route. The theory does not have a fallback position
behind connectedness. Kill the connection and you have killed
the theory. Del regards that as a virtue of its shape: it can
be wrong in a definite way.
3. From the paper. An infinite multiverse. If the number of
universes is infinite, and not merely very large, the chain
reaction can never complete. There would always be a next
universe, always more change, and time would never end,
because the ending requires a last universe and infinity does
not contain one. The spread could still run, and universes
could fall one by one forever, but the destination claim
would be unreachable, and the end of everything would not be
an event that ever happens.
4. From the paper. A remnant strikes the ring housing
specifically. A completed collapse that left a remnant
standing would count against the ring housing: the ring
offers survival no architectural route, and a survivor past a
completed collapse would strike it from the list. The spiral
housing, as a shape, is not exposed by that test the way the
ring is: its shape alone allows either outcome, a remnant or
none. But a remnant is not free under the spiral either. A
group left standing after a collapse elsewhere is a group
that held itself up, and under count 1 that strikes the
theory's centre, whatever the housing. What the ring carries
alone is narrower: it promised survival no architectural
route, and a remnant breaks that promise by itself, before
the centre is even reached. Under Option A in section 2,
this ring exposure is weakened: the shape alone no longer
promises no remnant, because the flat layer reaches across
any break. The remnant test now strikes the group condition
first, and the ring housing only through it.
5. From the paper. The dot event housing struck alone. If
spacetime is shown to be fundamentally continuous, smooth at
every scale with no smallest pieces and no network underneath,
then a universe is not a dot in a grid of universes, and the
dot event housing is ruled out: the mechanism it gives the
support, and the lowest rung it gives the spread, go with it.
That result would not wound the theory. The theory never
chose the dot event. It held it as one possibility among
five, and it continues with four, its claims unchanged,
because connectedness, the support, the spread, and the ending
were never stated in dot terms.
6. Addition, not from the paper. No trigger. No collapse ever
begins, so CU's antecedent is never satisfied. This weakens
CU to a conditional. Under R2, this is the repair, not a
falsification.
7. Addition, not from the paper, and retired in v2. v1's
seventh falsifier said: if q is below 1 and N is large,
Pr(all N collapse) = q to the power (N minus 1) is near zero,
and a stall is the expected outcome. That falsifier is built
on the independence assumption that section 7 now rejects.
Under the deterministic support model, the probability of
total collapse is roughly the chance GC_D holds, and it does
not decay with N. So a measured or derived q well below 1
does not falsify the destination claim. What would falsify
it is GC_D failing, count 1 above. Item 7 is kept here only
so the retirement is on the record, and it is not a live
falsifier in this draft.

## 12. Live check log

Gateway 127.0.0.1:8931/mcp, 14 backends, 168 tools, 2026-12-02.
Gateway was up at the start of this task. No tool disagreed
with any other tool on any number. Only meaningful checks are
listed here. The counting numbers from the Sentient Universe
paper, floor 63.2 percent, conditional 42 percent, and p*,
were in v1's section 11 and are removed here: they belong to
another theory and serve no purpose in this file.

- Science math_eval, "9+0.1*18+0.1*18": 12.600000000000001.
SymKit evalf, same expression: 12.6. Pycodemath math_verify,
"verify 9+1.8+1.8 == 12.6": VERIFIED symbolic. Stall example,
all three stand at 12.6.
- Science math_eval, "9+0.9+0.9": 10.8. Pycodemath math_eval,
same: 10.8000000000000. Survivors after one fall, still above
the line at 10. GC_D fails at R of size 2.
- Science math_eval, worked example steps: "12+(4+10)/2":
19.0. "4+(12+10)/2": 15.0. "10+(12+4)/2": 18.0. "12+10/2":
17.0. "10+12/2": 16.0. Pair 1 and 3 alone, 17 and 16, both
above the line. "8+(4+10)/2": 15.0. "4+(8+10)/2": 13.0.
"8+(0+10)/2": 13.0. "10+(8+0)/2": 14.0, exactly on the line,
stands. Step 5, "10+(0+0)/2": 10.0, below the line, falls.
Pycodemath math_verify, "verify 12+(4+10)/2 == 19": VERIFIED
symbolic, in v1. Step sizes 4, then 8, then 10, growing in
this example only.
- Science math_eval, "0.99**99": 0.36972963764972644. SymKit
evalf, same: 0.369729637649726. Pycodemath math_eval, same:
0.369729637649726. Chain probability in the idealized model,
q = 0.99, N = 100.
- Science math_eval, "0.9**99": 2.9512665430652825e-05, about
0.0000295. Chain probability in the idealized model, q = 0.9,
N = 100.
- Science math_eval, "0.999**99": 0.9056978449586677, about
91 percent. Chain probability in the idealized model,
q = 0.999, N = 100.
- Science math_eval, "0.99**999": 4.360732061682612e-05,
about 0.004 percent. Chain probability in the idealized
model, q = 0.99, N = 1000.
- Science math_eval, "0.999**999": 0.3680634882592229. SymKit
evalf, same: 0.368063488259223. Chain probability in the
idealized model, q = 0.999, N = 1000.
- Science math_eval, "0.99*(1-0.99**99)/(1-0.99)":
62.39676587267703, about 62.4. Pycodemath math_eval, same:
62.3967658726770. Expected completed steps E[K] for q = 0.99,
N = 100, stall model. Not more than 99.
- Science math_eval, "99/0.99": 100.0. Expected attempts in
the retry model, (N minus 1) divided by q, for q = 0.99,
N = 100.
- Science math_eval, "0.1*(1000-2*10)": 98.0. Theta bound
for N = 100, activity 10 each, f = 0.1: theta must exceed 98.
Science math_eval, "0.1*(10000000-2*10)": 999998.0. Theta
bound for N = 1,000,000, activity 10 each, f = 0.1: theta
must exceed 999,998, a line near a million.
- Local random spot check, not a gateway tool: 3,000 random
small cases, damage off, no neighbour weights, 2,114 cases
where GC held, 0 violations of the theta bound in Math
result 6a. A spot check, not a proof. The proof is in
section 4.
- Science math_eval, "1-1/1000": 0.999. Supremum example for
Open O5 case 2: end times 1 minus 1/i climb toward 1 without
reaching it.
- Rounding artifact, stated plainly: pycodemath math_verify
on "verify 0.99**99 == 0.36972963764972644" returned REFUTED
by numeric sampling in v1, because the two sides differ in
the 14th decimal place. That is a float rounding artifact,
not a real refutation. The exact value is 0.99 to the 99th,
and Science, SymKit, and pycodemath eval all agree on it to
the digits shown. No live check in this file is presented as
verifying a logical claim it did not check: the arithmetic is
checked, the classification and the contradiction are
arguments, and they are labelled as such.

## 13. Open items

O1. Units and measurement. No units for the load, no instrument
for a universe's share. F, w_ij, and theta are bookkeeping, not
measured quantities.
O2. What a dot is, inside the dot event housing only: a
fundamental piece of space, an individual event, or both.
Del's leaning is both. Not settled.
O3. What the support is made of, physically. Candidate readings
from the housings, none chosen, none a measurement.
O4. q is unmeasured and unmeasurable from inside one bubble.
Tau_step, v_expansion, and d are all unmeasured. Under the
deterministic reading of section 7, q may not even be the
right variable: the thing to measure would be whether GC_D
holds.
O5. End Variable: three cases for the end times, max attained,
finite supremum not attained, unbounded. Cases 2 and 3 are
vacuous inside this theory, because N is finite, and only
matter for Theory 5's possibly infinite multiverse. R5 added.
O6. CU contradiction repair, R1 to R5, Del still has to choose.
Until he does, Theories 5 and 7 cannot both be deposited as
a consistent set. R2's cost is now stated: it makes CU say
nothing about our universe. And per Argument 13, the choice
is between theories of time, Mach's time as change against
Newton's absolute time, not only between repairs.
O7. GC_D in the real multiverse is a claim about the world, not
a theorem. Activities and damages frozen during a cascade is
an assumption, Model A. Time equals change is a premise, not
a measurement. GC_D must be established separately after
each trigger.
O8. Tempo unreconciled: step sizes grow in the worked example,
Del's picture has the falls bunching closer in time. Neither
is a consequence of the other, and the paper does not pretend
they agree. Step growth is a worked example result, not a
theorem.
O9. Damage recovery unanswered: damage does not decrease during
a cascade in this sketch, and whether it can ever be recovered
from is future work.
O10. Activity aggregation unfinished: A = ACTION + EVENT =
CONSEQUENCES is conceptual, not arithmetic, and no counting
rule for happenings into a level is offered. Definition 2a
adds the zero means no change rule, but the aggregation rule
is still missing.
O11. The dot event cascade between levels is not modelled: the
graph notation models a single level, and a cascade between
levels is silent in the sketch, a limit, not a claim that no
such cascade could run.
O12. Wheeler's participatory universe, identified by an outside
audit as a neighbour of the support claim, is not yet verified
by Del's own sweep. It stands as the audit's find, clearly
labelled, and nothing in the theory rests on it.
O13. Lean to do only. No Lean proof is claimed in this file.
A Lean check of the fall operator on a finite set, or of the
least fixed point in at most N steps, is a candidate for a
small real proof once Mathlib is installed. Mathlib is not
installed, and no claim is made without it.
O14. Del's later sharpening, that time keeps going even if the
world ends, and time labels as human measurement, is
unconfirmed and not part of this formalization.
O15. The theta bound in Math result 6a needs a decision: f
shrinking like 1/N, or theta scaling with total activity, or
a different reading of the flat layer. The paper states
neither.
O16. The q variable needs a decision: keep it as an idealized
single successor model, or drop it in favour of GC_D as the
only chance-like quantity, the chance the condition holds.

## 14. Draft choices Del needs to confirm or change

1. Fall operator F_D includes damage, per E9. The repo file's
operator omitted it.
2. Frozen cascade, Model A: activities and damages fixed after
the trigger, with the dynamic Model B as a later extension.
3. GC_D includes damage, and the boxed "Total collapse iff GC"
is corrected: GC_D is necessary and sufficient for collapse
from EVERY nonempty proper trigger, with the converse proof
added. For one fixed trigger, collapse holds exactly when no
nonempty stable group is contained in V minus C_0.
4. AL corrected to AL_D: GC_D implies AL_D, and plain AL only
under the extra assumption that no universe is over its
damage tolerance. Slack and loss rule now includes the damage
disjunct.
5. Theta bound: theta must exceed f times (A_total minus 2
times A_max) when GC_D holds with damage doing no work.
Confirm the bound, and choose f shrinking like 1/N or theta
scaling with total activity.
6. Chain probability q kept as an idealized single successor
model only, with the independence assumption rejected, the
expected steps corrected to E[K] = 62.4 for q = 0.99 and
N = 100, and Falsifier 7 retired. Confirm q as a variable,
or drop it.
7. Expansion race, birth rate b, and downstream pipeline
moved outside the model. Birth rate kept as an optional
extension with a deterministic b_k at least 1 rule or a
branching process, not an average.
8. CU contradiction presented unresolved, repairs R1 to R5
listed, R2 recorded as judged cleanest in prior work with its
cost now stated, not adopted. Del chooses, and per Argument
13 the choice is between theories of time.
9. End Variable split into three cases, max attained, finite
supremum not attained, unbounded, and R5 added, with cases 2
and 3 stated as vacuous inside this theory.
10. T* defined as a supremum in the real numbers, and Math
result 11 carries an explicit finite tempo assumption.
A_i(t) = 0 exactly when no change is occurring is added as
Definition 2a.
11. Symbols local to this file. The shared symbol table across
all seven formalizations is proposed, not yet agreed.
12. Worked numbers, the stall example and the worked example,
are illustrations from the paper, not measurements by this
file. The counting numbers from the Sentient Universe paper
are removed from this draft.

## 15. What changed versus Formalization 01

The arithmetic in v1 was correct and is kept: the stall example
12.6 and 10.8, the worked example steps 19, 15, 18, 15, 13, 13,
14, 10, total 0, and the step sizes 4, 8, 10 in that example.
The q numbers are kept as arithmetic of the idealized model.
What changed is the logic around it.

- Math result 5 fixed: GC_D does not imply plain AL once
damage is included. Counterexample A_1 = 15, A_2 = 5,
theta = 10, D_1 above tau_1. The corrected claim is GC_D
implies AL_D, and plain AL only if no universe is over its
damage tolerance. Math result 6 fixed the same way: a fall
happens when damage exceeds tolerance or losses exceed slack,
with slack measured in the post trigger state.
- Theta bound added, Math result 6a: GC_D needs theta above
f times (A_total minus 2 times A_max). With f = 0.1 and
activity 10 each, N = 100 needs theta above 98, and a million
universes need a line near a million. The paper states
neither a shrinking f nor a scaling theta.
- Frozen cascade, Model A, replaces v1's self contradictory
Assumption 1. The dynamic Model B is a later extension.
- Closure versus sequential steps split: F_D is the closure,
F_{D,i} is the one at a time step, and both reach the same
final set. Trigger mapping added: each beginning maps to a
post trigger state X_0 and a starting fallen set C_0.
- Group theorem converse proof added, and the per trigger
requirement stated: GC_D(X_j) must hold for every beginning j.
- Step sizes demoted from a Math result to a worked example
result. A quiet universe with strong neighbour weights can
fall late.
- q model rewritten: the cascade is deterministic given its
structure, so its steps are not independent coin flips, the
"sharp point" was an artifact of assuming independence, and
the probability of total collapse is roughly the chance GC_D
holds, not decaying with N. Expected completed steps corrected
to E[K] = q times (1 minus q^(N-1)) divided by (1 minus q),
62.4 for q = 0.99 and N = 100, with the retry model stated
separately at (N minus 1) divided by q = 100.0. Falsifier 7
retired.
- Expansion race, birth rate, and downstream pipeline moved
outside the model. Birth average rule corrected: an average
b of at least 1 does not guarantee the count never reaches
zero. The chain versus expansion inequality is a dimensional
comparison, not a derived result.
- f is now strictly positive, 0 < f <= 1, as Assumption 0.
Architectures take Option A: local shape changes additional
support, not global reach, and the ring's distinctive claim
is weakened. Ring needs N >= 3.
- End Variable cases 2 and 3 stated as vacuous inside this
theory, because N is finite. R5 matters only for Theory 5's
possibly infinite multiverse.
- Contradiction section adds Argument 13: the contradiction
needs a clock the paper says it does not have, and the real
clash is Mach's time as change against Newton's absolute
time. CU's numbers carve out is matched by a proposed time
carve out, really R1 or R3. The two papers need one theory
of time.
- Falsification section corrected: items 1 to 5 are from the
paper, items 6 and 7 are additions, labelled as such. Item 7,
the q stall falsifier, is retired.
- Counting numbers from the Sentient Universe paper removed
from the live log and the open items. "Model result" label
removed as unused. Activity defined as change, Definition 2a,
so the terminal condition connects to Assumption 2. T* given
its ambient domain, the real numbers with the extended real
line.
- Lean is to do only, with no section in this file, per the
pattern in the prior v2 formalizations.
