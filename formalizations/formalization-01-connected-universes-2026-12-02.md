# Formalization 01: Connected Universes (Theory 7 of 7, canon draft v1, rework of existing)

DRAFT ONLY. NOT FOR DEPOSIT. NOT VERIFIED AS ORIGINAL. CANON DRAFT v1
for this theory.
Del must read this himself before any deposit or publication.
This is the first canon formalization draft for this theory. It is a
rework of the existing formalization in the formulizations repo,
06_connected_universes.md, which is not edited here. That repo file
stays on file. Section 13 lists what changed versus it.

Numbering scheme used in this file, and proposed for all seven
files: the number in the title is the draft version. 01 means
first draft. The theory number is given separately, 7 of 7.
The Time Is the Bottleneck files are the one exception to this
scheme: that theory's first draft is titled "Formalization 02"
and its second draft "Formalization 03", with the second draft
headed "canon draft v1". Under the scheme used here those two
files should be retitled Formalization 01 and Formalization 02.
That retitling is a follow up item, not done here, and no other
file is edited in this draft.

Source paper: Del's Theory of Connected Universes: The End of
Everything, DOI 10.5281/zenodo.24698397, v10, 2026-11-30, read
in full, 2026-12-02. The Connected Universes paper itself never
mentions Only Two Infinites. The contradiction between the two
papers is on the record only in Del's own v3 note in Only Two
Infinites, quoted in section 9.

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
verified as original.

Labels used in this file: Definition, Assumption, Math result,
Argument, Model result, Reported result, Open. A Definition is
true because of how the terms are set up. An Assumption is a
position adopted, not proved. A Math result follows from the
stated definitions and assumptions by the steps shown. An
Argument is reasoning that is not a mathematical proof. A Model
result is a conditional consequence of a physical model. A
Reported result comes from another paper or study, as cited in
Del's paper, and was not independently rechecked here. Open
means the question is not settled by this file. Nothing in this
file is labelled Proved for a definition. There is no Lean
section in this file: the only Lean checks available would be
calculator checks, and prior formalizations dropped Lean from
the public version when that was all it was. Lean is listed as
a to do in section 12 instead.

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

## Symbols

| Symbol | Plain meaning | Kind |
|---|---|---|
| V | The finite set of universes, {1, ..., N} | Set |
| N | Number of universes, finite, at least 2 | Count |
| A_i | Activity of universe i: happenings inside it, dimensionless level | Level |
| A_total | Sum of all A_i over V | Level |
| f | Flat support share, in [0, 1] | Share |
| w_ij | Neighbour weight from j to i, at least 0, symmetric | Weight |
| N(i) | Neighbours of universe i | Set |
| theta | The single shared survival line, above 0 | Threshold |
| S_i | Support of universe i | Level |
| D_i | Damage carried by universe i, at least 0 | Level |
| tau_i | Structural tolerance of universe i, above 0 | Threshold |
| s_i | Slack of universe i, S_i minus theta | Level |
| L_ij | Loss to universe i from the fall of universe j | Level |
| C | Set of fallen universes | Set |
| F_D(C) | Fall operator with damage: C plus every universe that falls given C | Function |
| C_n | Fallen set after step n | Set |
| C_inf | Final fallen set, the fixed point of the cascade | Set |
| GC_D | Group condition with damage: no proper nonempty group sustains itself | Predicate |
| AL | Alone below the line: every A_i is below theta | Predicate |
| q | Chance the next universe collapses given the previous collapse, in [0, 1] | Probability |
| tau_step | Time for one step of the chain, one fall to the next | Time |
| b | New universes made per step, at least 0 | Rate |
| T* | Supremum of times at which some universe still stands | Time |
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

Assumption 1 (fixed activities during a cascade). During a
cascade run, the activities of the universes still standing
are held fixed: a standing universe's A_i does not grow or
shrink while the falls proceed, except where the paper has
already specified a change, a universe's damage rising under
Definition 5, or a universe winding down toward zero under
the sixth beginning of section 6. A model in which activity
can grow inside surviving universes while the cascade runs,
new happenings refilling what the falls remove, is a later
extension of this sketch, not part of it, and nothing claimed
below is claimed for such a model.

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
What the ring would give the theory, if it is the true
housing, is an ending with no remnant path. Under the ring
there is no outside to escape to, and no stretch a break can
strand and leave standing on its own, because a loop has no
far side.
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
road to survival, as the ring closes the remnant path, or
leave a road open, as the spiral leaves its remnant stretch a
chance. But that road is one the totality claims close for the
real structure: a remnant standing past a completed collapse
would be a group of universes holding itself up, and the group
condition of section 4 leaves no housing a remnant to stand
in. Which ending arrives runs through the support, the line,
and the totality claims, under every housing alike. The
disagreement between the ring and the spiral is real: about
what is possible if the condition failed, not a pair of
machines producing different endings on their own.

Argument 3 (reach is global, extra holding is local). The
flat layer is a separate layer, laid over every local pattern:
a complete global dependency, in which every universe
contributes to every other whatever the local graph says. So
while f is above zero, even universes in separate components
of the local graph, with no path of neighbour joins running
between them, remain globally coupled, and no local break
disconnects anyone from the whole. The theory asserts that
the local graph is in fact a single connected piece. But a
fall's reach does not depend on that assertion. The local
graph governs the extra holding. The global layer governs the
reach, and it has no gaps for a shape to open. Reach, extra
holding, and the order of the dying are three different facts,
and the paper keeps them apart.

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

Definition 6 (fall operator, with damage). Let C be the set
of fallen universes. Set A_j = 0 for j in C. Activities of
standing universes are held fixed during the cascade, by
Assumption 1. Write S_i(C) for the support of i computed from
the standing set only. Then the fall operator is

F_D(C) = C union {i not in C: S_i(C) is below theta, or D_i
is above tau_i}.

This is an appendix addition. It corrects error E9 in the
repo file: the repo file's Definition 3 omitted damage,
although the paper's fall condition is support OR damage.
The corrected file uses F_D, with damage in the operator.

Definition 7 (cascade). Starting from a trigger set C_0
containing the first fallen universe or universes, iterate
C_{n+1} = F_D(C_n). The cascade reaches a fixed point
C_inf, the union of all C_n.

Math result 1 (monotonicity, appendix Lemma 1). If C is a
subset of C', then F_D(C) is a subset of F_D(C'). Proof: every
term in S_i(C') is at most the corresponding term in S_i(C),
because fallen universes contribute zero and the sums range
over fewer standing universes. So S_i(C') is at most S_i(C).
If S_i(C) is below theta, then S_i(C') is below theta. Damage
only adds falls, it never removes one, so the same holds with
damage included.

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
paper states but does not prove.

Definition 8 (sequential update rule). When a universe falls,
the recompute is global and immediate: every remaining universe
loses its flat share of the fallen one at once, and its
neighbours lose their neighbour terms as well. Support loss
reaches everyone simultaneously. The collapses do not. After
each recompute, the falls are taken one at a time, in the order
in which universes sit below the line, recomputing after each
fall before the next is taken. That is what one at a time means
in this notation: the loss is everywhere at once, and the dying
is one by one.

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

Definition 9 (group support). For nonempty R in V and i in R,
S_i(R) is i's support computed from within the group alone,
counting only the contributions of the group's own members.
D_i is unchanged: damage is a property of the universe itself,
not of the group.

Definition 10 (group condition with damage, GC_D). For every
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
above tau_i, contradicting GC_D.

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
first fall, and not only of one run.

Definition 11 (alone below the line, AL). For every i in V,
A_i is below theta. No universe is self sufficient. Standing
is always collective. A quiet universe, whose own activity is
small, lives its whole life close to the line, held up mostly
by what flows in from the others, while a busy universe has
room to spare.

Math result 5 (GC_D is strictly stronger than AL, appendix
Theorem 5). GC_D implies AL, but not conversely. Proof of the
first direction: GC_D applied to R = {i} gives A_i below
theta, since S_i({i}) = A_i. For the converse, take the paper's
own example: N = 3 in a ring, A_i = 9, theta = 10, f = w = 0.1.
Then S_i(V) = 9 + 0.1 times 18 + 0.1 times 18 = 12.6, at least
10, so all three stand, while A_i = 9 is below 10. After one
falls, each survivor has S_i = 9 + 0.9 + 0.9 = 10.8, at least
10, so the pair sustains itself. GC_D fails at R of size 2,
and the cascade stalls with two standing. Both numbers are
checked live in section 11. This is exactly the paper's worked
stall, now a proof that AL is insufficient.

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

Math result 6 (slack and loss ordering). Write s_i for a
universe's slack, its support minus the line, S_i minus theta:
how far above the line it sits. Write L_ij for what the fall
of universe j takes from universe i: the flat share of j's
activity, and, where j is a neighbour of i, the neighbour term
with it, (f + w_ij) times A_j, with w_ij read as zero where
there is no neighbour connection. Then total collapse holds
exactly when the universes can be ordered, starting from the
triggered one, so that each next universe's slack is less than
the losses it has already taken from the falls before it in
the order: its slack is eaten, fall by fall, until the losses
exceed it and it crosses. The inequality is strict, and the
boundary case is worth naming: if the losses a universe has
taken exactly equal its slack, its support sits exactly on the
line, and it stands, as Universe 3 stands at exactly 14 in
Step 4 of the worked example in section 5. A universe falls
only when the losses pass its slack, not when they merely
reach it.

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
state). The group condition is a property of a structure in a
state, not a permanent label a structure wears. As activities
change, a structure can move into satisfying the condition, or
out of it. The worked example in section 5 runs on a structure
that crosses that line: in its standing state the condition
fails, because had Universe 2 fallen first, the pair left
standing, Universes 1 and 3 at 17 and 16, could have held
itself up. The disaster inside Universe 1 changes the
activities, and in the wounded structure no group can stand.
Same universes, same connections, different state, different
verdict. The theory's assertion is about the state the real
structure is in when the first fall comes. The seven beginnings
of section 6 are not interchangeable in what they do to the
structure before the first fall. A disaster inside one universe
weakens that universe and touches nothing else. An intrusion
can touch several universes at once. A merger rewrites two
universes at their shared boundary. The theory asserts, at full
strength across exactly that difference, that whichever
beginning starts the chain, the state it leaves behind satisfies
GC_D at the moment of the first fall. That is asserted of the
real structure. It is not derived from the beginnings, and no
list of beginnings could derive it.

## 5. The worked example, run by hand

The paper works one example by hand, on the smallest cast that
can show it, with every number small enough to check by hand.
Del worked it by hand when the equation was being settled, and
the steps below are that run, unchanged. All steps are checked
live in section 11.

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

Math result 7 (step sizes grow). The steps of the cascade can
be sized in the theory's own currency. Write delta A_k for the
size of the k-th step: the activity removed by the k-th fall,
the whole activity of the universe that falls at that step,
leaving the total at once. In the example, the three falls
remove 4, then 8, then 10. The steps grow. They do not shrink,
and no rule is claimed here, by constant factor or otherwise,
that they shrink. The quiet universes live nearest the line
and fall first, while the busy ones, carrying the most
activity, tend to fall last, so the activity removed by each
fall tends to grow as the cascade runs. The step sizes are not
durations. They are not any one universe's local time, and they
are not a meta time standing over the whole, which this theory
does not adopt. The index k is the order of the falls
themselves: the steps are counted along the sequence of
collapses, a derived ordering.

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

## 6. Damage, the seven beginnings, and the downstream pipeline

Math result 8 (damage can trigger what support alone would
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

Argument 9 (we may already be downstream). The reaction may
already have been set off somewhere else. Once any universe
anywhere sets it off, every connected universe stands in a
cause and effect pipeline, downstream of a first collapse it
had no part in. Our universe's position in the sequence is
unknown. We may be in the middle of it. For all we know,
another universe has already fallen, and the reaction that
will set off all the others, including ours, is already moving.
It does not have to start with us. It does not have to start
with an intrusion into us. Being downstream is enough. The
theory does not predict that this has happened. It says the
pipeline makes it possible, and that no universe in the
pipeline gets to know its position in advance.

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

## 7. The chain as a probability: q

Definition 12 (chain probability q). Let q be the chance the
next universe collapses given the previous collapse, in [0, 1].
This is a NEW variable, not in the paper and not in Del's
Cosmic Chain Reaction draft. It makes the chain testable as a
probability, not just as a yes or no. It is a proposal for Del
to confirm, not settled. Del's draft says, in his confirmed
formal wording: "Two universes merge. They collapse. Time ends
for those universes. The collapse spreads to the next universe,
like a telephone game. That universe collapses, but in its own
way. The collapse spreads to the next. It continues, one at a
time, until all universes collapse. Time ends when the last
universe collapses, because no change remains." In the q
language, that wording is q = 1: each collision causes the next
end, with certainty.

Math result 9 (all N collapse). If the steps are independent
with the same q, then

Pr(all N collapse given a trigger) = q to the power (N minus 1).

The exponent is N minus 1, not N, because the trigger is the
first collapse, and N minus 1 further collapses are needed to
finish the set. Expected number of steps to end is N minus 1
if q = 1, longer if q is less than 1, infinite in expectation
if the chain can stall. Worked numbers, all checked live in
section 11, with Science and SymKit and pycodemath agreeing:

- q = 0.99, N = 100: 0.99 to the 99th = 0.3697, about 37
percent. So even at 99 percent per step, a hundred bubbles
all collapsing is only about 37 percent likely.
- q = 0.9, N = 100: 0.9 to the 99th = 0.0000295, about
0.003 percent.
- q = 0.999, N = 100: 0.999 to the 99th = 0.9057, about
91 percent.
- q = 0.999, N = 1000: 0.999 to the 999th = 0.3681, about
37 percent.
- q = 0.99, N = 1000: 0.99 to the 999th = 0.0000436, about
0.004 percent.

That is a sharp point Del needs to see: "each collision causes
the next end" in the draft is q = 1, a strong assumption, not
a mild one. A chain needs q very close to 1 to end a large
finite N. The chain mechanism itself is already published:
Chain Inflation (Freese and Spolyar, 2005), vacuum decay as a
chain reaction, and the Unwinding Inflation cascade. No paper
was found using it as a multiverse wide sequential end of all
bubbles ending time itself. Not found is not proof of
originality, and the combined form is not verified as original.

Argument 10 (chain versus expansion). The chain must beat
expansion to reach all bubbles. In step terms: tau_step is
less than d over v_expansion, where d is the distance to the
next bubble and v_expansion is the speed space grows between
bubbles. If tau_step is larger, the chain falls behind and dies
out. The closest published case, Kleban, Cosmic Bubble
Collisions, has bubbles merging into an ever growing cluster,
and expansion beating the chain is normal there, so the chain
must beat expansion to reach all bubbles. Tau_step,
v_expansion, and d are all unmeasured.

Argument 11 (birth versus death). Let b be new bubbles made
per step from wall energy, in [0, infinity). Net change per
step = b minus 1. If b is at least 1 on average, the count never
reaches zero, and the chain dies out. The draft condition three
is exactly b less than 1 on average. B is unmeasured.

Open O4 (q is unmeasured and unmeasurable from inside one
bubble). Q is the chance the next universe collapses given the
previous one, and we live inside one universe. No measurement
from inside can fix q. Tau_i, the time for step i, v_chain,
v_expansion, and b are all unmeasured too. The q formalization
turns the chain from a yes or no into a probability, but it
does not make that probability measurable.

## 8. The terminal condition and the end of time

Definition 13 (terminal condition). Add the activities into
one total, A_total, the sum of A_i over all the universes.
While A_total is above zero, something somewhere is still
happening. The cascade ends when every universe has fallen and
every A_i is zero, which is to say when A_total = 0. At that
point no change remains anywhere, and there is nothing left in
which time can be labeled or counted. Because every activity
in the sum is nonnegative, the total can stand at zero only
when every single activity is zero: no positive happening is
cancelled by a negative one, because there are no negative
ones.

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

Definition 14 (last fall time). T* = sup{t: some i in V is
standing at t}. The supremum of the times at which some
universe still stands. This is an appendix addition from the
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

Open O5 (the End Variable: max versus sup, three cases).
Del raised this himself on 2026-11-30: if all universes end,
there is no more time and no species to make time, and the
same for numbers, no species to make a number. He said he
never accounted for the variable of a universe ending, and
then the rest doing so too. In the Two Infinites formalization
this was written as T_last = max over i of t_end_i. That
formula assumes a maximum exists, and it does not always
exist. Three cases must be investigated separately. This is
the same fork as the CU contradiction, seen from the other
side: Newton's empty time survives the last change, Leibniz's
relational time does not.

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

Only Two Infinites holds only as empty time in the first case,
if T continues after T_last, and falls if T ends at T_last. In
cases 2 and 3 there is no T_last to argue from, and the End
Variable question has to be restated in terms of the supremum,
or of unbounded end times.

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

## 9. The contradiction with Only Two Infinites

This section is the most important in the file. Read it before
anything else is published from either paper.

Definition 15 (the two claims). Connected Universes, Theory 7,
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
record in one direction only, in this paper's note.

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
Either TT restricts its claim to the actual universe's future,
or CU restricts its claim to the multiverse's contents. Cost:
one of the two theories gives up a sentence it currently
states without qualification.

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
each paper.

This file does not pick one for Del. Do not publish both papers
without resolving this. A reader who finds the contradiction
will treat it as a defect in both. Del's own note is honest,
but honesty about an inconsistency is not the same as fixing
it.

## 10. Falsification conditions, formalized

From the paper's section 10, formalized. A theory that nothing
could count against is not saying anything, so here is what
would count against this one.

1. GC_D fails in the real structure. A self sustaining proper
subgroup exists at the first fall: a group of universes shown
to hold itself up after a collapse elsewhere, its members'
supports computed from within the group alone standing at or
above the line once the cascade has run its course. That
counts against the theory itself, not against one housing or
one reading of it, under any housing: ring, spiral, web, dot
event, or marbles. A surviving remnant past a completed
collapse is the plainest form of it, since a remnant is a
group that held itself up. The theory's centre is exposed
here on purpose.
2. No trigger. No collapse ever begins, so CU's antecedent is
never satisfied. This weakens CU to a conditional. Under R2,
this is the repair, not a falsification.
3. Disconnectedness. A demonstration that universes are
necessarily causally isolated: that no universe can stand in
any connection to any other, that events in one universe cannot
in principle register in another. Shown as a matter of
principle, it would falsify connectedness itself, not merely
one housing of it. In the terms of section 1, that is a
universe, or a group of universes, coupled to nothing: the
flat share zero for it, and no contribution arriving by any
route. The theory does not have a fallback position behind
connectedness. Kill the connection and you have killed the
theory. Del regards that as a virtue of its shape: it can be
wrong in a definite way.
4. An infinite multiverse. If the number of universes is
infinite, and not merely very large, the chain reaction can
never complete. There would always be a next universe, always
more change, and time would never end, because the ending
requires a last universe and infinity does not contain one.
The spread could still run, and universes could fall one by
one forever, but the destination claim would be unreachable,
and the end of everything would not be an event that ever
happens.
5. A remnant strikes the ring housing specifically. A
completed collapse that left a remnant standing would count
against the ring housing: the ring offers survival no
architectural route, and a survivor past a completed collapse
would strike it from the list. The spiral housing, as a shape,
is not exposed by that test the way the ring is: its shape
alone allows either outcome, a remnant or none. But a remnant
is not free under the spiral either. A group left standing
after a collapse elsewhere is a group that held itself up,
and under count 1 that strikes the theory's centre, whatever
the housing. What the ring carries alone is narrower: it
promised survival no architectural route, and a remnant breaks
that promise by itself, before the centre is even reached.
6. The dot event housing struck alone. If spacetime is shown
to be fundamentally continuous, smooth at every scale with no
smallest pieces and no network underneath, then a universe is
not a dot in a grid of universes, and the dot event housing is
ruled out: the mechanism it gives the support, and the lowest
rung it gives the spread, go with it. That result would not
wound the theory. The theory never chose the dot event. It
held it as one possibility among five, and it continues with
four, its claims unchanged, because connectedness, the support,
the spread, and the ending were never stated in dot terms.
7. The chain stalls. If q is below 1 and N is large, Pr(all N
collapse) = q to the power (N minus 1) is near zero, and a
stall is the expected outcome, not a surprise. A measured or
derived q well below 1 for large N would falsify the
destination claim as a certainty, and leave only the
conditional form: if the chain runs to the end, time ends.

## 11. Live check log

Gateway 127.0.0.1:8931/mcp, 14 backends, 168 tools, 2026-12-02.
Gateway was down at the start of this task and was restarted.
No tool disagreed with any other tool on any number, except
for one rounding artifact noted below. Only meaningful checks
are listed here.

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
symbolic. Pycodemath math_verify, "verify 10+(8+0)/2 == 14":
VERIFIED symbolic. Step sizes 4, then 8, then 10, growing,
as the paper says.
- Science math_eval, "1-(1-1/100)**99": 0.6302703623502736.
SymKit evalf, same: 0.630270362350273. Pycodemath math_eval,
same: about 0.630270362350273. Counting floor, about 63.2
percent. This number is reused from the counting argument in
the Sentient Universe paper (formulas draft section 1), not
from the Connected Universes paper, and it is labelled as such
here. It is checked, not claimed as CU content.
- Science math_eval, "(1-2/e)/(1-1/e)" with e =
2.718281828459045: 0.41802329313067355, about 42 percent.
Conditional counting number, same reuse as above.
- Science math_eval, "1-2**(-1/9)": 0.07412528771270954.
SymKit evalf, same: 0.0741252877127096. The p* threshold for
N = 10. Science math_eval, "1-(1-0.07412528771270954)**9":
0.4999999999999999, 0.5 by construction. Counting reuse, as
above.
- Science math_eval, "0.99**99": 0.36972963764972644. SymKit
evalf, same: 0.369729637649726. Pycodemath math_eval, same:
0.369729637649726. Chain probability, q = 0.99, N = 100.
- Science math_eval, "0.9**99": 2.9512665430652825e-05, about
0.0000295. SymKit evalf, same: 2.95126654306528e-5.
Pycodemath math_eval, same: 2.95126654306528e-5. Chain
probability, q = 0.9, N = 100.
- Science math_eval, "0.999**99": 0.9056978449586677, about
91 percent. Chain probability, q = 0.999, N = 100.
- Science math_eval, "0.99**999": 4.360732061682612e-05,
about 0.004 percent. Chain probability, q = 0.99, N = 1000.
- Science math_eval, "0.999**999": 0.3680634882592229. SymKit
evalf, same: 0.368063488259223. Chain probability, q = 0.999,
N = 1000.
- Science math_eval, "1-1/1000": 0.999. Supremum example for
Open O5 case 2: end times 1 minus 1/i climb toward 1 without
reaching it.
- Rounding artifact, stated plainly: pycodemath math_verify
on "verify 0.99**99 == 0.36972963764972644" returned REFUTED
by numeric sampling, because the two sides differ in the
14th decimal place, left 0.36972963764972677 against right
0.36972963764972644. That is a float rounding artifact, not a
real refutation. The exact value is 0.99 to the 99th, and
Science, SymKit, and pycodemath eval all agree on it to the
digits shown. The same kind of artifact was noted in the UBI
formalization. No live check in this file is presented as
verifying a logical claim it did not check: the arithmetic is
checked, the classification and the contradiction are
arguments, and they are labelled as such.

## 12. Open items

O1. Units and measurement. No units for the load, no instrument
for a universe's share. F, w_ij, and theta are bookkeeping, not
measured quantities.
O2. What a dot is, inside the dot event housing only: a
fundamental piece of space, an individual event, or both.
Del's leaning is both. Not settled.
O3. What the support is made of, physically. Candidate readings
from the housings, none chosen, none a measurement.
O4. q is unmeasured and unmeasurable from inside one bubble.
Tau_i, v_chain, v_expansion, d, and b are all unmeasured.
O5. End Variable: three cases for the end times, max attained,
finite supremum not attained, unbounded. No T_last exists in
cases 2 and 3. R5 added.
O6. CU contradiction repair, R1 to R5, Del still has to choose.
Until he does, Theories 5 and 7 cannot both be deposited as a
consistent set. R2's cost is now stated: it makes CU say
nothing about our universe.
O7. GC_D in the real multiverse is a claim about the world, not
a theorem. Activities held fixed during a cascade is an
assumption. Time equals change is a premise, not a measurement.
O8. Tempo unreconciled: step sizes grow, Del's picture has the
falls bunching closer in time. Neither is a consequence of the
other, and the paper does not pretend they agree.
O9. Damage recovery unanswered: damage does not decrease during
a cascade in this sketch, and whether it can ever be recovered
from is future work.
O10. Activity aggregation unfinished: A = ACTION + EVENT =
CONSEQUENCES is conceptual, not arithmetic, and no counting
rule for happenings into a level is offered.
O11. The dot event cascade between levels is not modelled: the
graph notation models a single level, and a cascade between
levels is silent in the sketch, a limit, not a claim that no
such cascade could run.
O12. Wheeler's participatory universe, identified by an outside
audit as a neighbour of the support claim, is not yet verified
by Del's own sweep. It stands as the audit's find, clearly
labelled, and nothing in the theory rests on it.
O13. The counting numbers in section 11, floor 63.2 percent and
conditional 42 percent, belong to the Sentient Universe
counting argument, not to this paper. They are checked here,
not claimed as CU content.
O14. Lean to do only. No Lean proof is claimed in this file.
A Lean check of the fall operator on a finite set, or of the
least fixed point in at most N steps, is a candidate for a
small real proof once Mathlib is installed. Mathlib is not
installed, and no claim is made without it.
O15. Del's later sharpening, that time keeps going even if the
world ends, and time labels as human measurement, is
unconfirmed and not part of this formalization.

## 13. Draft choices Del needs to confirm or change

1. Fall operator F_D includes damage, per E9. The repo file's
operator omitted it.
2. GC_D includes damage, and the boxed "Total collapse iff GC"
is corrected: GC_D is necessary and sufficient for collapse
from EVERY nonempty proper trigger. For one fixed trigger,
collapse holds exactly when no nonempty stable group is
contained in V minus C_0.
3. Chain probability q is a NEW variable, not in the paper or
the draft. Del needs to confirm q as a variable, and choose
q = 1 as the draft assumption, or q less than 1 with a
probability instead of a certainty.
4. Chain conditions as inequalities: tau_step less than d over
v_expansion, and b less than 1 on average. Confirm, change,
or drop.
5. CU contradiction presented unresolved, repairs R1 to R5
listed, R2 recorded as judged cleanest in prior work with its
cost now stated, not adopted. Del chooses.
6. End Variable split into three cases, max attained, finite
supremum not attained, unbounded, and R5 added.
7. T* defined as a supremum, not a maximum, and Math result 11
carries an explicit finite tempo assumption.
8. Symbols local to this file. The shared symbol table across
all seven formalizations is proposed, not yet agreed.
9. Worked numbers, the stall example and the worked example,
are illustrations from the paper, not measurements by this
file. The counting numbers are reused from the Sentient
Universe argument, labelled as such.

## 14. What changed versus the repo formalization 06

The arithmetic in the repo file was correct and is kept: the
stall example 12.6 and 10.8, the worked example steps 19, 15,
18, 15, 13, 13, 14, 10, total 0, and the step sizes 4, 8, 10.
What changed is the logic around it.

- E9 fixed, two parts. The fall operator now includes damage:
F_D(C) = C union {i not in C: S_i(C) below theta or D_i above
tau_i}. The boxed "Total collapse iff GC" is corrected to the
exact statement in Math result 4: GC_D is necessary and
sufficient for collapse from EVERY nonempty proper trigger,
and for one fixed trigger the exact condition is no stable
group inside V minus C_0.
- The paper itself is now the source, read in full, not only
the repo appendix. The five architectures, the seven
beginnings, the downstream pipeline, the tempo picture versus
step arithmetic, the marbles answer, the finitude demand, and
the paper's own honesty rules are all in this file, with the
paper's own qualifications kept.
- The chain probability q is new in this draft, with the sharp
point that q = 1 is a strong assumption: at q = 0.99 and
N = 100, all collapsing is only about 37 percent.
- The terminal condition now carries the max versus sup
distinction, the three End Variable cases, and the finite
tempo assumption in Math result 11. T* is a supremum.
- The CU contradiction is restated with duration, not only
with no maximal element, per the Two Infinites v2 rebuild.
R5 is added. R2's cost is stated: it makes CU say nothing
about our universe.
- Labels are corrected throughout: cosmology style claims are
Model results or Arguments, not Math results; the counting
numbers are labelled as reused from another paper; the
outside audit reading is labelled as not Del's model; the
Wheeler identification is labelled as unverified.
- Lean is to do only, with no section in this file, per the
pattern in the prior v2 formalizations.
