# Formalization 02: Only Two Infinites (Theory 5 of 7, canon draft v2)

DRAFT ONLY. NOT FOR DEPOSIT. NOT VERIFIED AS ORIGINAL. CANON DRAFT v2
for this theory.
Del must read this himself before any deposit or publication.
This is the second formalization draft for this theory. It replaces
Formalization 01 for this theory as the working canon draft.
Formalization 01 is not edited. It stays on file.

Numbering scheme used in this file, and proposed for all seven
files: the number in the title is the draft version. 02 means
second draft. The theory number is given separately, 5 of 7.
The Time Is the Bottleneck files are the one exception to this
scheme: that theory's first draft is titled "Formalization 02"
and its second draft "Formalization 03", with the second draft
headed "canon draft v1". Under the scheme used here those two
files should be retitled Formalization 01 and Formalization 02.
That retitling is a follow up item, not done here, and no other
file is edited in this draft.

Source paper: Del's Theory of Only Two Infinites: Numbers, Time,
and the Finitude of Everything Else, DOI 10.5281/zenodo.24664975
(concept DOI 10.5281/zenodo.24642517). Latest version DOI
10.5281/zenodo.24704459, v3, 2026-12-01, 14 pages. Paper read in
full, 2026-12-02, including Del's own v3 note "A note on my own
work". This formalization is theory 5 of 7 in scope: 1 Collective
Manifestation, 2 Time Is the Bottleneck, 3 AI Revolution, 4 Why It
Will Never Be Good Enough, 5 Two Infinites, 6 UBI, 7 Connected
Universes. Theories 6 and 7 are not covered here.

What this file builds on: ~/workspace/formulizations/
05_two_infinites.md and FORMULAS_CORRECTED_2026-12-01.md section 05,
the formulizations check (formulizations-check-2026-12-01.md),
Pax walkthrough: The_Math_Step_by_Step.pdf section 05, and the
formulas draft sections 5 and 6 (formulas-all-theories-draft-
2026-12-01.md). It also applies the two reviews Del pasted on
2026-12-02, one from Claude in 15 sections and one from ChatGPT
in 7 points. Every point in both reviews is applied here, overlaps
counted once.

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
calculator checks, and prior formalizations dropped Lean from the
public version when that was all it was. Lean is listed as a to
do in section 11 instead.

## The idea in plain words

Ask what is infinite, and the answers come quickly. Space. The
universe. Possibility. God. The paper says the list feels long
because the word is used loosely, for anything too big to picture.
Use it strictly, and the list collapses to two: numbers and time.

Everything made of things ends. Galaxies end, stars burn out,
planets are ground down, swallowed, or frozen. Even the largest
multiverse counts ever proposed count possibilities rather than
things. A catalogue of possible chairs is not a pile of chairs.

Numbers have no last member. For any number there is a next one.
Time has no final moment, in the standard picture of the universe,
and it needs no observer and no event in order to pass. Every other
candidate is finite but enormous, or unproven, or numbers or time
again in costume.

The paper is honest about its own weak spots. Space is the one
honest challenger, and its seat is left open: if spatial infinity
is ever established, this theory falls to three. And Del's own v3
note records a real contradiction with his Connected Universes
theory, in the paper itself. That contradiction is stated plainly
in section 8. It is not resolved here, and it is not resolved
silently. Del still has to choose a repair, and this draft adds a
fifth repair, R5, that v1 did not have.

The main change in v2 is that the definitions now say what they
mean. In v1, "endless" meant "no maximal element". That is not
the same as "never runs out". The interval [0, 1) has no maximal
element, yet it is only one unit long. Three things in v1 broke
because of that gap: the contradiction proof, the borrowed
infinity test, and the space test. All three are rebuilt here
around a single rule: endless means unbounded in the domain's
own measure.

## Symbols

| Symbol | Plain meaning | Kind |
|---|---|---|
| D | One candidate domain: numbers, time, space, expansion, and so on | Set |
| C | The candidate set under examination | Set |
| A(C) | The admitted set: domains in C passing all three tests | Set |
| I_N, I_T, I_space | Pass indicators, each 0 or 1, for numbers, time, space | Indicator |
| N | The counting numbers, 0, 1, 2, 3, and on | Set |
| S(n) | Successor of n, S(n) = n + 1 | Function |
| T | Time, modelled as a set of moments with a proper time measure | Set |
| tau(t) | Elapsed proper time at moment t, from a fixed starting moment t0 | Measure |
| End_order(D) | No maximal element: for every x in D there is a y in D with x before y | Predicate |
| End_dur(T) | Unbounded future duration: for every M above 0 there is a t in T with tau(t) minus tau(t0) above M | Predicate |
| Ext_inf(Space) | Unbounded spatial extent: geodesic diameter unbounded under a stated geometry | Predicate |
| Obs(D) | Observer independent: End of D is a fact about the structure alone, still true after deleting every mind, counter, and clock | Predicate |
| Irr(D) | Irreducible: End of D survives when numbers are bounded and when time is bounded, separately | Predicate |
| Q(t) | A quantity that grows with time, tested for borrowed infinity | Function |
| a(t) | Cosmological scale factor at time t, not the literal size of the universe | Function |
| chi | Fixed comoving separation between two objects | Distance |
| d(t) | Physical separation at time t, d(t) = a(t) times chi | Distance |
| t_end_i | End time of universe i, in the Connected Universes picture | Time |
| sup_i t_end_i | Supremum of the end times: the smallest upper bound, not necessarily an attained last end | Time |

A note on shared symbols across the seven theories. Symbols do
not mean the same thing in every theory, and this file does not
reuse a symbol with a different meaning without saying so. F and
G do not mean the same thing here as in Theories 2, 3, and 4. In
Theory 4, F is total findings and G is genuine findings. In
Theory 3, F_t is public fear and G is loop gain. In this file, F
and G are not used as standalone symbols at all. Tau in this
file is proper time. Tau_i in Theory 7 is a tolerance, an
appendix addition there, and does not appear here. Gamma and
epsilon are input coefficients in Theory 3 and do not appear in
this file. Until a shared symbol table is agreed for all seven
formalizations, read every symbol as local to its own file.

A note on appendix additions. The predicates End, Obs, and Irr,
and the admitted set notation, are additions made in the
formulizations repo file 05_two_infinites.md. They are not
symbols in Del's paper itself. This file keeps them because they
make the sorting rule exact, and labels them as appendix
additions wherever they appear. The fall operator, the lemmas,
and the group condition used in Theory 7 do not appear in this
file at all, and no lemma is listed here that is not actually
in this file. The symbols e_a(s) and tau_i, listed in v1 but
never used there, are removed here. The papers speak in prose;
the formulas are the formalization's, not the papers'.

## 1. The three tests, rebuilt

Definition 1 (endless, per domain). Endless means unbounded in
the domain's own measure, not merely "no maximal element".
The measure differs by domain, and the table in section 7
states the set and the measure for each candidate.

For numbers: End(N) means for every n in N there is a larger
n in N, with no largest number. The measure is count.

For time: End(T) means End_dur(T). For every M above 0 there
is a t in T with tau(t) minus tau(t0) above M. However much
finite duration is named, there is a later moment beyond it.
End_order(T) alone, no maximal moment, is not enough. The
interval [0, 1) has no maximal element, yet its total length
is 1. A universe could reach a physical endpoint after a finite
amount of proper time without possessing a final moment inside
the spacetime. That distinction is the whole of the v1 gap,
and it is fixed here by requiring duration, not only order.

For space: End does not apply, because space has no succession
order. Space is tested by Ext_inf(Space) instead, defined in
section 6. A finite spatial region can still contain infinitely
many mathematical points. Infinite cardinality does not mean
infinite physical extent.

Definition 2 (observer independent). Obs(D) holds when the
endlessness of D is a fact about the structure D alone. Delete
every mind, every counter, every clock. If the endlessness dies
when the observers die, it was a feature of the observers, not
of the world.

Definition 3 (irreducible, as dependence). Irr(D) holds when
the endlessness of D survives with numbers bounded and with
time bounded, separately. That is the paper's own test, stated
in its section 2: the endlessness "traces back to numbers or to
time, and it vanishes when its lender is removed. Freeze time,
and an expanding distance freezes at a finite value."

Write the rule out, because v1 got it backwards. Numbers must
not derive their endlessness from time. Time must not derive
its endlessness from numbers. Every other candidate must not
derive its endlessness from either of those two. A domain does
not fail its own test by deriving from itself: the lender in
each case is the other domain, or one of the two for a third
candidate.

Representation is not reduction. A map that merely represents
one domain in another does not make the first borrowed from
the second. The map f(n) = n sends numbers into time, order
preserving and unbounded. The map floor(t) sends time into
numbers. Under v1's definition, each would borrow from the
other and neither would pass, and any infinite space would
fail the same way. Under the dependence rule, a map counts
as a reduction only if bounding the lender bounds the
borrower: if time is cut off at a finite duration and the
candidate's endlessness vanishes with it, the candidate is
time borrowed. If numbers are cut off at a finite largest
number and the candidate's endlessness vanishes with it, the
candidate is number borrowed. A coordinate system represents
time but does not create time. A number line represents space
but does not create space. What counts as a reduction is
stated here as dependence, and the kind of map does not
decide it: a one to one map, an order preserving injection,
a map onto the whole domain, or an order isomorphism are all
representations unless the dependence test is also passed.

Definition 4 (admitted). D is admitted when its endlessness,
its observer independence, and its irreducibility all hold,
each in the sense defined above for that domain. The admitted
set is A(C) = {D in C: endless(D) and Obs(D) and Irr(D)}.
The paper's claim is that A(C) = {N, T}, plus space if space
is infinite.

Assumption 1 (mathematical realism). Obs(N) = true, adopted
as a position, not proved as a definition. The successor rule
S(n) = n + 1 can be defined without reference to observers,
and removing minds does not remove the rule. That shows the
structure can be specified without observers. It does not by
itself establish that mathematical objects exist independently
of observers. That is the Platonist position. Del's paper
adopts it openly, in the words of Frege and Godel, and names
the cost: Paul Benacerraf pressed the problem of how creatures
in space and time can know anything about objects outside
space and time that can cause nothing. The paper inherits that
problem and does not solve it. In v1 this was labelled
Definition 5. That label was wrong. It is an assumption, and
it is labelled as one here. The same honesty applies to time:
Obs(T) is Newton's commitment, not a measurement, and
Leibniz's relational account is the competing position. See
section 4.

Math result 1 (the count formula). With candidate set C =
{N, T, space}, the size of the admitted set is |A(C)| = I_N
+ I_T + I_space, where each I_D is 1 if domain D passes all
three tests and 0 otherwise. Numbers contribute their own
indicator, not a fixed 1 smuggled in silently. Del adopts
I_N = 1 under Assumption 1. Then the paper's result follows:
1 + 1 + 0 = 2. But now the formula tells the reader what is
assumed. If Assumption 1 is dropped, I_N falls to 0 and the
count falls with it.

The count alone does not identify the set, and v1's four
cases hid a fifth. The cases are: numbers and time pass,
space finite, gives A(C) = {N, T}, size 2, the paper's
position; numbers and space pass, time bounded, gives
A(C) = {N, space}, size 2, a different set with the same
size; numbers, time, and space all pass, gives size 3;
numbers only, gives A(C) = {N}, size 1; numbers and time
pass but space is finite is the paper's position, and the
phrase "the list closes at one" after removing time quietly
assumes space is finite. The thesis is that A(C) = {N, T},
not only that |A(C)| = 2. Every case description in this
file states its space assumption explicitly.

Open O1. The classification is bookkeeping over a chosen
candidate list, under chosen definitions of the three tests.
It is not a theorem classifying every possible domain. A
candidate not on the list is not ruled out by the count. The
paper's claim "nobody has ever produced a third kind" is a
claim about the published record, not a proof that no third
kind exists.

## 2. Numbers

Math result 2 (End(N) holds). For every n in N, n is less
than n + 1, and n + 1 is in N. So there is no largest number.
The successor rule is S(n) = n + 1. The arithmetic (n + 1)
minus n = 1 for every n is checked live in section 10, but
that check is arithmetic only: it verifies the subtraction,
it does not by itself verify the claim that endlessness holds.
The proof is the rule itself, one step, and it is the whole
proof: the rule cannot stop, because adding one always
produces a number. The claim that the rule has no possible
stop is the potential infinity sense the paper uses, not a
completed totality of all numbers sitting somewhere.

Math result 3 (Euclid's primes, worked example). Euclid
proved around 300 BCE that prime numbers are more than any
assigned multitude of primes: from any finite list of primes
a further prime can always be produced. Worked example,
checked live: take the first six primes, 2, 3, 5, 7, 11, 13.
Their product plus 1 is 30031. Pycodemath factorint(30031)
gives 59 times 509, certificate VERIFIED, each factor proven
prime, re-multiplied to give the number back. Neither 59 nor
509 is in the starting list. So the list of primes cannot be
finished. Say it plainly, because v1 garbled it: the argument
produces a prime not on the list, not necessarily 30031
itself. 30031 is composite, and that is exactly Euclid's
point.

Argument 1 (Cantor does not add an ontological category
under the paper's counting rule). Cantor proved in 1891 that
the real numbers are more numerous than the counting numbers,
and that every set is smaller than the set of its subsets, so
the sizes of infinity form an endless hierarchy with no
largest member. The paper's answer is that the claim counts
domains, not sizes. Every one of Cantor's infinities sits on
the numbers side of the ledger. The hierarchy is sizes inside
the numbers domain, not a new kind of domain. This is a
classification choice, not a theorem supplied by Cantor.
Cantor's theorem is a mathematical result about cardinality.
It does not establish that all mathematical infinities should
count as one philosophical domain. The paper chooses to count
domains rather than sizes, and says so. If a critic insists
on counting sizes instead of domains, then time must be
recounted by the same rule, and the honest statement of the
thesis in that vocabulary is: every infinity anyone has ever
exhibited is either mathematical or temporal. The paper
accepts that statement as equivalent to its own. No live
check in this file is presented as verifying Cantor's theorem:
checking a small growth example would not do that, and v1's
small checks are dropped here for that reason.

Open O2 (Irr(N) is asserted, not proved). A relationalist
about number could argue that counting is a temporal
activity, reducing N to T. The paper's answer is the
convergence argument: any counting species gets the same
integers, because sooner or later numbers must be used, to
measure the passing of time, distance, or relative density,
and once numbers are used, elementary arithmetic holds
universally. Karl Sabbagh stated the core of it in 2005.
That is evidence against conventionalism, not a proof of
irreducibility. The paper also concedes the Benacerraf debt
openly: Paul Benacerraf pressed the problem of how creatures
in space and time can know anything about objects outside
space and time that can cause nothing. The paper inherits
that problem and does not solve it. Count it as an open debt
of the numbers side, not a hidden one.

Open O3 (fictionalism and formalism). Hartry Field argued in
1980 that mathematics can be understood as a useful fiction.
Formalism treats advanced mathematics as a game with symbols.
If either view is right in its strongest form, numbers are
human devices, and human devices die with humans. The paper
answers with the convergence argument above: a fiction is
free, its author could have written it otherwise, and other
cultures write other fictions. Arithmetic is not free in this
way. No culture, and on Sabbagh's argument no species, gets a
coherent arithmetic in which two and two make five, or in
which the primes run out at some large but final member.
That is an argument, not a measurement, and it stays Open.
It attacks Assumption 1 directly, and Assumption 1 is where
the attack belongs.

## 3. Time, and what endlessness means for it

Definition 5 (time). Time is modelled as a set of moments
(T, prec) with a proper time measure tau, and End(T) means
End_dur(T): future elapsed proper time is unbounded. The
paper's claim is about endings, not beginnings. A thing can
have a beginning and no end. A ray in geometry has exactly
one endpoint and runs forever in the other direction.
Counting also began, with the first counter, and the sequence
it opened has no last member. Beginning is not the opposite
of infinity in this paper's sense. Ending is.

Model result 1 (standard cosmology, conditional). In the
standard Lambda CDM model with a cosmological constant, the
future is future inextendible and has no final moment. The
time coordinate extends without a final moment, and the far
future approaches de Sitter space: a universe with no matter
in it at all, no events, no clocks, nothing happening, and it
still has a temporal structure built into it. This is a
conditional consequence of a physical cosmological model, not
a Math result, and v1 mislabelled it. It supports an
indefinitely extending future cosmic time coordinate under
those assumptions. It does not independently settle Newton
versus Leibniz. The paper states this precisely, and this
file keeps the precision: cosmology supports the statement
that the standard model contains no final moment. It does
not, by itself, prove the metaphysical statement that time
passes in a wholly empty universe. "De Sitter has no events"
is a classical idealization: quantum de Sitter has a thermal
temperature. The paper already hedges this, and the hedge
is kept here.

Open O4 (Obs(T) is a commitment, not a measurement). Obs(T)
holds under Newton's definition of absolute duration:
absolute, true, and mathematical time flows equably without
relation to anything external, and duration persists whether
motions are swift, slow, or none at all. Clocks measure time;
they do not manufacture it. Obs(T) fails under Leibniz's
relational definition: time is an order of successions,
instants considered without the things in them are nothing
at all, so an empty universe has no before and after. The
paper takes Newton's side openly and says plainly that
taking it is a commitment, not a measurement. No instrument
detects the flow of time in a void. The relational alternative
has its own cost: it makes the universe's temporal extent a
summary of its contents, so the question whether time
continues after the last event is ruled meaningless by
definition rather than answered.

Open O5 (Barbour). Julian Barbour argued in 1999 that time
does not exist at all, that reality is a collection of
configurations, of Nows, and passage is an appearance. If he
is right, time is not infinite but absent, and the list falls
to one, assuming space is finite. The paper does not believe
the programme has carried physics with it, and the working
cosmology of the field continues to be written in a time
that extends indefinitely. But Barbour is the deepest rival
to the second infinity, and he is not defeated here.

Open O6 (Bousso). Bousso and coauthors argued in 2011 that
eternal inflation predicts that time will end, in the sense
that observers in that framework have a probability of
reaching a cutoff in finite time. The result is contested on
its own ground: the cutoff can be read as a regulator, a
device of the calculation, and on that reading time extends
without bound. This is a contested reading, not a settled
result, and it stays Open. A cutoff is not obviously a last
moment, and Falsifier 3 in section 9 is reworded for that
reason: "time is bounded", not "time has a final moment".

Open O7 (relativity and the fusion of space and time). In
general relativity, space and time are fused into a single
spacetime. A reviewer will ask how time can be granted its
independence while space is withheld from it, when physics
treats them as one fabric. The paper's answer has two parts.
First, the roles inside the fabric are not symmetric: spatial
directions can be traversed in both senses and may close on
themselves, while the temporal direction in our universe has
an arrow and, in the standard model, no final moment. Second,
the treatment of space is not a denial. It is an open
verdict. If spacetime as a whole is one substance, then the
question becomes which of its aspects carries infinity, and
the answer the evidence currently gives is: the temporal
aspect, endless in the model; the spatial aspect, undecided.
The fusion objection changes the bookkeeping. It does not
change the result. Whether that answer is enough is Open.
One separation is kept explicit here, because v1 blurred it:
the time arrow and time duration are different things. The
thermodynamic arrow of time does not prove that time has
infinite future duration. A universe can have an arrow of
time and still have a finite future. Keep these as separate
arguments.

## 4. Borrowed infinity, rebuilt

Definition 6 (time borrowed). A quantity Q is time borrowed
if Q is a function Q: T to the nonnegative reals such that
for every finite cutoff, Q is bounded on the time before the
cutoff, while Q is unbounded over all of T, and T itself is
unbounded in duration. Freeze time at any finite duration
and Q is bounded. The infinity is the infinity of the
parameter, and the parameter must itself be unbounded in
duration for the test to mean anything.

Argument 2 (the criterion is not an order theorem). The
repo file presented the borrowed infinity lemma as if it
were a theorem of order theory. It is not. It establishes
local boundedness and global unboundedness. It does not by
itself prove one infinity reduces to another in the order
isomorphism sense. The reduction notion needs Definition 3,
the dependence test, and it is, in the end, a philosophical
criterion, not a lemma. Pax section 05 says the same. This
file labels it a criterion throughout, and Math result 6 in
v1 is relabelled as this argument.

Counterexample 1 (why v1's test was too loose). Let T be
[0, 1) and Q(t) = 1 / (1 minus t). For every cutoff before
1, Q is bounded. As t approaches 1, Q goes to infinity.
Checked live: Q(0.9) = 10, Q(0.99) = 100, Q(0.999) = 1000,
and the limit as t approaches 1 from below is infinity.
Yet the total time interval is only 1 unit long. So v1's
conditions, local boundedness plus global unboundedness,
do not establish that the quantity is unbounded only
because time continues indefinitely. A Big Rip model, not
the standard model, makes the same point in physics: the
scale factor diverges in finite time. The test needs the
duration condition in Definition 6, and v1 did not have it.

Argument 3 (expansion is time indexed, classification
conditional). In the standard model, the distance between
two far apart galaxies grows forever. Take the simplest
growing form, a(t) = e^{H t}, with H set to 1 in the worked
units. At any finite time it is finite: SymKit evalf gives
e^{10} = 22026.4657948067, and e^{100} is about 2.688 times
10^{43}. Both finite, however large. The limit as t goes to
infinity is infinity. The integral from 0 to 10 of e^t dt is
e^{10} minus 1, about 22025.465794806717, checked live with
pycodemath, certificate VERIFIED by cross check against
independent quadrature, error estimate 9.74e-28. The cross
check with the Science MCP agrees: science math_eval gives
exp(10) = 22026.465794806718, the same number to the digits
shown. Terminology corrected: a(t) is the cosmological
scale factor, not the literal size of the universe. The
physical separation of two comoving objects is d(t) =
a(t) times chi, where chi is their fixed comoving
separation. So expansion passes the first two tests, no end
in principle and no observer required, and its classification
as borrowed is conditional, not proved by the numbers. The
chosen exponential expansion model is locally finite and
globally unbounded over an unbounded time parameter. That
demonstrates time indexed growth. Its classification as
borrowed infinity additionally depends on the proposed
irreducibility criterion in Definition 3. The numbers are
correct. The interpretation is where the assumptions enter.

## 5. The finite counts

Argument 4 (the finite counts). The famous figure of 10 to
the 500th power, from string theory, is a count of possible
universes: a lower bound on the distinct vacuum states the
theory allows, since revised upward in some counts to around
10 to the 272,000th power (Taylor and Wang, 2015).
Possibilities are not things. A catalogue of possible chairs
is not a pile of chairs. Checked live: pycodemath gives
10^{500} as a 501 digit integer, finite. The ratio of the two
counts is 10^{272000} over 10^{500} = 10^{271500}, checked
live by exponent subtraction, 272000 minus 500 = 271500.
A bigger finite number is still a finite number. The
multiverse as a list of possibilities belongs on the numbers
side of the ledger, and it proves the point instead of
breaking it. Eternal inflation, taken at its strongest,
exhibits the two infinities working together: an endless
process is endless in time, and its products, at any moment,
are a multitude, and a multitude is a number. This is an
argument plus arithmetic, not a Math result on its own, and
v1's label is corrected here. The arithmetic in it is the
exponent subtraction, and that is what the live check
verifies.

Reported result 1 (the physical world ends). Galaxies end by
quenching, the shutdown of star formation, after which a
galaxy births no new stars and fades as the ones it has burn
out. Stars burn out. Planets are ground down, swallowed, or
frozen. Fred Adams and Greg Laughlin mapped this future in
The Five Ages of the Universe in 1999: the era of stars ends
at around 10 to the 14th power years, black holes are gone by
around 10 to the 100th power years, and the final era is an
infinitely long decline toward equilibrium. The decline is
long. The things in it are finished. These are the paper's
figures as cited, not independently rechecked here.

## 6. Space, now testable in principle

Definition 7 (spatial extent). Ext_inf(Space) holds when the
spatial extent is unbounded under a stated geometric
definition, for example unbounded geodesic diameter: for
every M above 0 there are two points in space whose shortest
path distance is above M. The geometry must be stated with
the predicate, because a flat space can be infinite like a
plane or finite like a torus, closed without curvature, and
a flat torus has finite spatial extent while having no
boundary. In v1, space could not be tested at all, because
Definition 1 needed a succession order and space has none.
The open seat was not open under the formalism. It is now:
the test is extent, not succession, and not cardinality. A
finite spatial region can still contain infinitely many
mathematical points. Infinite cardinality does not
automatically mean infinite physical extent.

Reported result 2 (space, the open seat). The observable
universe is finite. The whole universe's spatial extent is
unknown. The Planck collaboration's 2018 results measure the
curvature of space as consistent with flat, with the curvature
density at 0.001 plus or minus 0.002, and no measurement with
error bars can ever certify a curvature of exactly zero.
Flatness, in any case, does not decide size. Joseph Silk,
asked whether we may ever know if the universe is finite or
infinite, answered that we may never know. Di Valentino,
Melchiorri, and Silk reported in Nature Astronomy that the
Planck data on their own prefer a closed, hence finite,
universe at high confidence, in tension with other
measurements. Checked live, the Planck interval arithmetic:
science math_eval gives 0.001 minus 0.002 = minus 0.001, and
0.001 plus 0.002 = 0.003, so the interval [minus 0.001,
0.003] contains 0, which is why the measurement is
consistent with flat. Del's own belief, stated in the paper,
is that space is finite too. That is held as a belief, not as
a result. The seat stays formally open, because a seat on
this list is awarded by proof and not by conviction.

Open O8 (space seat). Del believes space is finite, but
belief is not a result, and the seat is awarded by proof.
Ext_inf gives the test the proof would have to pass. Until
it is passed, or its negation is proved, the seat stays open.

## 7. The classification table, with set and order stated

Each row now states the set being tested and the order or
measure used, because v1's table did not. Divisibility's
"End: yes" in v1 was density, and the interval [0, 1] is
dense with a maximum, so density is not endlessness. That
row is corrected here.

| Candidate | Set and measure | Endless? | Observer independent? | Irreducible? | Verdict |
|---|---|---|---|---|---|
| N | N, order less than, measure count | yes | yes, under Assumption 1 | asserted | Admitted, under Assumption 1 |
| T, standard cosmology | moments, order prec, measure proper duration tau | yes, End_dur, under Model result 1 | Newtonian yes, relational no | asserted | Admitted, with commitment |
| Space | points, metric, measure geodesic diameter | unknown, test Ext_inf | yes if infinite | unknown | Open seat |
| Expansion | values in R, parameter t, measure duration | yes, as d(t) = a(t) chi | yes | conditional, Argument 3 | Time indexed, classification conditional |
| Entropy and change | S(t), parameter t | yes, as a function of t | yes | conditional | Conditional, not established |
| Divisibility | points in [0, 1], dense, maximum 1 | no, density is not endlessness | yes | conditional | Conditional, not established |
| Possibility, actualist | descriptions, language and encoding not yet specified | conditional | yes | conditional | Open, conditional on description reduction |
| Possibility, Lewis | concrete worlds, multitude plus spacetimes | yes, if the worlds exist | yes | potentially irreducible | Open, possible third infinity |
| God, everlasting | duration | yes | yes | conditional | Reduced to T, conditional |
| God, timeless | not applicable | not applicable | not applicable | not applicable | Outside scope |
| Mathematical universe | structures, catalogue | yes | yes | conditional | Reduced to N, conditional |

Argument 5 (the rest of the challengers, now conditional).
Entropy and change are functions of t and presuppose
succession, but merely being a function of time does not
establish that their infinity is borrowed from time. A
physical quantity can depend on time and still have
independent properties of its own. Divisibility is the
density of the reals, and describing the continuum with real
numbers does not by itself prove that the physical geometry
of space is nothing more than numbers. Possibility, in the
actualist treatment, is number borrowed only if possibilities
are descriptions, and calling all actualist possible worlds
countable structures needs justification: a collection of
possible world descriptions is not automatically a countable
set merely because descriptions can be written in language.
The language, the encoding, and the mathematical structure
being counted must be specified, and they are not specified
here. So entropy, divisibility, and possibility are moved to
conditional or open status until the reduction rule in
Definition 3 is applied to each one with its dependence
test stated. The mathematical universe, Max Tegmark's view
that all mathematical structures exist physically, is number
borrowed in this paper's sorting only on the paper's premise
that mathematical existence does not drag physical existence
behind it. A reader who accepts Tegmark's premise should
translate the thesis into his vocabulary, where it becomes a
claim about which structures are realised, and there the two
disagree. That disagreement is noted, not papered over.

Argument 6 (Lewis's fork, corrected). Possibility, in David
Lewis's concrete plurality, is not classified here as reduced
to numbers plus time. That was v1's direct contradiction:
its table said "Reduced to N plus T" while its Open O8 said
the reduction stands if possibilities are descriptions and
falls if they are concrete worlds, and Del's paper states
explicitly that if Lewis is right, possibility becomes a
third infinity and a physical one. The corrected
classification is in the table above: Possibility, Lewis, is
potentially irreducible, Open, possible third infinity.
Possibility, actualist, is conditional on the description
reduction, Open. Do not classify Lewis's worlds as reduced
while simultaneously acknowledging that the reduction fails
if his metaphysics is correct. The paper declines the
purchase, and flags the disagreement as a genuine fork in
metaphysics rather than a settled point. The reader who
follows Lewis should read the list as two plus his.

Open O9 (Sewell's mirror). Kip Sewell published Forever
Finite in 2023, arguing that infinity is not a coherent
property of anything real: not of number sets, not of space,
not of successions in time, not of possibilities. The paper
answers on the definition: its claim never asks infinity to
be a property of a completed thing. It asks only for the
absence of an end: no last number, no final moment. To
defeat that, the finitist must show that the successor rule
can fail, that there is a number after which addition of one
is impossible in principle, or that the succession of moments
can be shown to terminate by logic rather than by physical
contingency. Nothing in the finitist literature the paper
has read attempts the first, because arithmetic is the ground
the finitist himself stands on. Whether that answer is
enough is Open.

## 8. The contradiction with Connected Universes

This section is the most important in the file. Read it
before anything else is published from either paper.

Definition 8 (the two claims). Connected Universes, Theory 7,
asserts CU: when the last universe falls, no change remains,
and time ends. Only Two Infinites asserts TT: time has no
final moment, and under Definition 5 in this draft, TT means
future elapsed proper time is unbounded, End_dur(T).

Argument 7 (the contradiction, restated with duration).
CU implies not TT, under the duration reading. If time ends
by approaching a bound T* without including it, T has no
maximal element, so v1's proof, which used only
End_order, finds no contradiction. The contradiction only
holds if TT means unbounded duration. Under the duration
reading it does hold: CU says future proper time is bounded
by the last fall, TT says it is unbounded. That is the
contradiction, and it is real. The fall operator, the lemmas,
and the group condition used to prove the cascade in Theory
7 are appendix additions in 06_connected_universes.md, not
symbols in the Connected Universes paper itself, and they
are not needed for this result: the contradiction is between
the two papers' plain claims, and it holds whatever the
cascade details are, once TT is read as unbounded duration.

Reported result 3 (Del's own v3 note). Del added a note to
Only Two Infinites v3, section "A note on my own work", after
publication. His exact words, quoted from the paper: "In Del's
Theory of Connected Universes: The End of Everything (Zenodo, DOI
10.5281/zenodo.24698397), I argue that when the last universe
falls, no change remains and time itself ends. That is a final
moment for time, the very thing this paper's falsification
conditions name: show that time has a final moment, and my second
infinity falls. So the two theories cannot both be right. If the
Connected Universes theory is true, this theory is disproven:
time was finite all along, boxed in by an end it had not reached
yet, and the list of true infinities closes at one. I leave both
papers standing as written, with the contradiction on the record
between them, where anyone can see it." The Connected Universes
paper itself never mentions Only Two Infinites. The contradiction
is on the record in one direction only, in this paper's note.

Open O10 (the repairs, Del still has to choose). Five repairs
are listed here. None is adopted. Del needs to choose one, or
state a sixth.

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
That judgement is recorded here, not adopted, and its cost
is now stated plainly, which v1 did not do: if CU becomes
"if a first collapse occurs, time ends", combined with "time
never ends" you get "no first collapse occurs". Connected
Universes then says nothing about our universe. R2 is not
free. It costs that theory its content about the actual
world.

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

R5, finite or bounded ends, new in this draft. Connected
Universes needs finitely many universes, or bounded end
times, for a last end to exist at all. See Open O11. If
there are infinitely many universes with unbounded end
times, there is no last end, and the cascade never finishes
in the sense CU needs. Cost: R5 restricts CU to a finite
multiverse or a bounded end time set, and that clashes with
the eternal inflation section of this paper, in which pocket
universes are produced without end. Del would have to say
which picture of the multiverse he is using in each paper.

This file does not pick one for Del. Until Del chooses, both
papers stand as written, with the contradiction on the record,
and neither theory can be deposited as part of a consistent
set with the other.

Open O11 (the End Variable, and whether time ends with the
last change). Del raised this himself on 2026-11-30: if all
universes end, there is no more time and no species to make
time, and the same for numbers, no species to make a number.
He said he never accounted for the variable of a universe
ending, and then the rest doing so too. In v1 this was written
as T_last = max over i of t_end_i. That formula assumes a
maximum exists, and it does not always exist. Three cases
must be investigated separately.

Case 1: a finite maximum exists and is attained by an actual
last ending. Then T_last is the time of that last ending, and
the question is: does T continue after T_last with no clocks
reading it, or does T end at T_last.

Case 2: end times approach a finite supremum without any last
ending. Example: t_end_i = 1 minus 1/i. The supremum is 1.
Checked live in the sense that 1 minus 1/1000 = 0.999, and
the values climb toward 1 without ever reaching it. There is
no last ending, and the supremum is an upper bound, not the
time of an actual last event.

Case 3: end times are unbounded, so no finite last ending
exists. Example: t_end_i = i, that is 1, 2, 3, and on. Every
universe ends at a finite time, yet there is no last end.
So "all end, therefore a last end, therefore empty time or
time ends" does not follow. With infinitely many universes,
each ending at a finite time, every universe ends yet there
is no last end.

Only Two Infinites holds only as empty time in the first
case, if T continues after T_last, and falls if T ends at
T_last. In cases 2 and 3 there is no T_last to argue from,
and the End Variable question has to be restated in terms
of the supremum, or of unbounded end times. This is the same
fork as the CU contradiction, seen from the other side:
Newton's empty time survives the last change, Leibniz's
relational time does not. It is also the question behind
Del's later sharpening, still unconfirmed, that time keeps
going even if the world ends, and humans invented time
labels such as minutes and hours as a measurement, like
inches or centimeters, while counting may be universal. That
sharpening is not part of this formalization until Del
confirms it.

## 9. Falsification conditions, formalized

1. Produce a third domain passing all three tests, with the
tests in the rebuilt senses of section 1. Space is the
standing candidate; a settled demonstration of spatial
infinity, in the Ext_inf sense of section 6, would do it.
So would a successful defence of Lewis's concrete plurality,
accepted on grounds independent of the taste for parsimony.
So would any physical magnitude shown to be actually
unbounded in a way that is neither a count nor a duration.
2. Break numbers. Show that the successor structure of the
numbers is a human convention that could coherently have
been otherwise, and explain the convergence of arithmetic
across cultures and, prospectively, other species, away.
That attacks Assumption 1, and it is where the attack
belongs.
3. Break time. Show that time is bounded, not as a contested
reading of a cutoff in one inflationary framework but as a
settled result, and the second infinity falls. A cutoff is
not obviously a last moment, and the wording here is
"bounded", not "has a final moment", for that reason.
Show, with Barbour, that time does not exist at all, and
it falls further.
4. Collapse the two into one. Show that duration is nothing
but a count of changes, and counts nothing but numbers.
Then the list is one, and the one is numbers. The paper
names this as the deepest single threat to the pairing, and
does not believe the relational reduction succeeds, for the
reasons Newton gave. Under Definition 3, that reduction
would have to pass the dependence test: bound numbers and
show time's endlessness vanishes, or bound time and show
numbers' endlessness vanishes.

## 10. Live check log

Gateway 127.0.0.1:8931/mcp, 14 backends, 168 tools, 2026-12-02.
Gateway was up at the start of this task. No tool disagreed
with any other tool on any number. Only meaningful checks are
listed here. Small arithmetic examples that would imply
machine verification of logic that was not checked, such as
a bare 2 to the 10 for Cantor, are not listed.

- pycodemath math_eval, "2*3*5*7*11*13+1": 30031.
pycodemath factorint(30031): 59 times 509, certificate
VERIFIED, each factor proven prime, re-multiplied to give
the number back. Euclid worked example. pycodemath
math_verify, "verify 59*509 == 30031": VERIFIED symbolic.
- pycodemath math_eval, "integrate exp(t) dt from 0 to 10":
e^{10} minus 1, about 22025.465794806717, certificate
VERIFIED by cross check against independent quadrature,
error estimate 9.74e-28. SymKit evalf exp(10):
22026.4657948067. Science math_eval exp(10):
22026.465794806718. Same number, two tools agree.
Expansion worked numbers.
- pycodemath math_eval, "1/(1-0.9)": 10. "1/(1-0.99)":
100. "1/(1-0.999)": 1000. SymKit limit of 1/(1 minus t)
as t approaches 1 from below: infinity. Science math_eval
"1/(1-0.99)": 99.99999999999991, agrees to the digits
shown. Counterexample 1: Q(t) = 1/(1 minus t) on [0, 1)
is unbounded while the interval is only 1 unit long.
- pycodemath math_eval, "0.001-0.002": minus 0.001.
"0.001+0.002": 0.003. Planck curvature interval
[minus 0.001, 0.003] contains 0.
- pycodemath math_eval, "1+1+0": 2. "1+0+1": 2.
Science math_eval, "1+1+0": 2, "1+0+1": 2, "1+1+1": 3.
Count formula arithmetic only: the sums are arithmetic,
the set identification in section 1 is the argument, and
no live check is presented as verifying the classification
itself.
- pycodemath math_eval, "272000-500": 271500. Ratio of the
two multiverse counts is 10^{271500}. Pycodemath refused
the direct power 10^{272000} as too costly, over 200,000
bits, so the ratio was checked by exponent subtraction
instead, which is the exact arithmetic the ratio needs.
- pycodemath math_eval, "1-1/1000": 0.999. Supremum
example for Open O11 case 2: end times 1 minus 1/i climb
toward 1 without reaching it.
- pycodemath math_verify, "verify (n+1)-n == 1": VERIFIED
symbolic. Successor arithmetic only. It verifies the
subtraction, not the claim that endlessness holds.

## 11. Open items

O1. Candidate list exhaustiveness. The classification covers
the candidates on the list, not every possible domain.
O2. Irr(N) asserted, not proved. Counting may reduce to time.
Convergence is evidence, not proof. Benacerraf debt open.
O3. Fictionalism and formalism not defeated, only answered by
the convergence argument. They attack Assumption 1 directly.
O4. Obs(T) is Newton's commitment, not a measurement.
Leibniz's relational definition gives the opposite verdict.
O5. Barbour's timeless physics not defeated. If right, the
list falls to one, assuming space is finite.
O6. Bousso's time ending reading contested, not settled. A
cutoff is not obviously a last moment.
O7. Relativity fusion objection answered in the paper, not
proved. Which aspect of spacetime carries infinity is Open.
Time arrow and time duration are separate arguments.
O8. Space seat open. Ext_inf now gives the test, but no
proof either way exists. Del believes space is finite, but
belief is not a result.
O9. Sewell's finitist mirror answered on the definition, not
refuted. The successor rule failing is the bar, and it has
not been met.
O10. Lewis's concrete plurality is a genuine fork. The
reduction stands only if possibilities are descriptions, and
the actualist countable claim needs a language, an encoding,
and a structure specified before it can be counted.
O11. CU contradiction repair, R1 to R5, Del still has to
choose. Until he does, Theories 5 and 7 cannot both be
deposited as a consistent set. R2's cost is now stated:
it makes CU say nothing about our universe.
O12. End Variable: three cases for the end times, max
attained, finite supremum not attained, unbounded. No
T_last exists in cases 2 and 3.
O13. Entropy, divisibility, and possibility classifications
are conditional or open until the dependence test in
Definition 3 is applied to each one.
O14. Lean to do only. No Lean proof is claimed in this file.
A Lean check of the successor rule, S(n) = n + 1 with no
maximal element, is a candidate for a small real proof once
Mathlib is installed, since the natural number successor is
in Lean's core. Not attempted here, because Mathlib is not
installed and no claim is made without it.
O15. Del's later sharpening, time keeps going even if the
world ends, and time labels as human measurement, is
unconfirmed and not part of this formalization.
O16. The dependence test in Definition 3 is a proposal in
this draft. Del needs to confirm that "remove the lender
and the endlessness vanishes" is the test he meant in the
paper's section 2, or state a different one.

## 12. Draft choices Del needs to confirm or change

1. Endless means unbounded in the domain's own measure:
count for numbers, proper duration for time, geodesic
diameter for space. End_order alone is not enough for time.
2. Irreducibility means dependence: End(D) must survive
with numbers bounded and with time bounded, separately.
Representation is not reduction.
3. The count formula carries I_N explicitly, with I_N = 1
adopted under Assumption 1, mathematical realism. The
thesis is the set A(C) = {N, T}, not only the size 2.
4. The CU contradiction is presented unresolved, with
repairs R1 to R5 listed, R2 recorded as judged cleanest in
prior work but with its cost now stated, not adopted. Del
chooses.
5. The End Variable is split into three cases, max attained,
finite supremum not attained, unbounded, and R5 is added.
6. Lewis's concrete plurality is classified as potentially
irreducible, Open, possible third infinity. Entropy,
divisibility, and actualist possibility are conditional or
open, not reduced.
7. Symbols are local to this file. The shared symbol table
across all seven formalizations is proposed, not yet agreed.
The admitted set is renamed A(C) to stop S meaning three
things, and t* for a cutoff is not used in this draft to
avoid confusion with T* for a last fall time.
8. Worked numbers, uniform expansion with H = 1, the Euclid
example with the first six primes, the 10^{500} and
10^{272000} counts, are illustrations and Reported results,
not measurements by this file.

## 13. What changed versus Formalization 01

The arithmetic in v1 was mostly correct and is kept: Euclid
30031 = 59 times 509, e^{10} about 22026.4658, the integral
about 22025.4658, 10^{272000} over 10^{500} = 10^{271500},
the Planck interval [minus 0.001, 0.003], the Adams and
Laughlin figures as cited. What changed is the definitions
the whole paper rests on.

- Count formula now carries I_N, with I_N = 1 adopted under
Assumption 1, and the thesis is stated as the set
A(C) = {N, T}, with the missing fifth case, time bounded
and space infinite, giving size 2 with a different set.
- Endless is now unbounded in the domain's own measure.
End_order and End_dur are distinguished, and the [0, 1)
interval shows why the distinction matters.
- Irreducibility is now the dependence test from the
paper's own section 2, with the self reference fixed and
representation distinguished from reduction.
- The borrowed infinity criterion is kept as a criterion,
and the expansion classification is now conditional on it,
with the Q(t) = 1/(1 minus t) counterexample showing why
v1's test was too loose. a(t) is called the scale factor,
with d(t) = a(t) times chi.
- Space now has a test, Ext_inf, unbounded geodesic
diameter, instead of no test at all.
- Lewis is corrected from "Reduced to N plus T" to
potentially irreducible, Open, possible third infinity.
Entropy, divisibility, and actualist possibility are moved
to conditional or open.
- Obs(N) is relabelled from Definition 5 to Assumption 1,
mathematical realism. Cantor is relabelled from Math result
to Argument 1, and its small growth checks are dropped.
Cosmology is relabelled from Math result to Model result.
The finite counts are relabelled from Math result to
Argument 4. Divisibility's "End: yes" is corrected to no,
density is not endlessness.
- The CU contradiction proof is restated with duration, so
it is airtight under the new definition and honest about
why it was not airtight under the old one. Falsifier 3 now
says "time is bounded". R2's cost is stated: it makes CU
say nothing about our universe. R5 is added: CU needs
finitely many universes or bounded end times, and that
clashes with eternal inflation.
- The End Variable is split into three cases, max attained,
finite supremum not attained, unbounded, with the
1 minus 1/i and 1, 2, 3 examples.
- The Euclid sentence is fixed to "a prime not on the list,
not necessarily 30031 itself". The admitted set is renamed
A(C). Unused symbols e_a(s) and tau_i are removed. The
appendix list names only items actually in this file.
- The numbering scheme is fixed to title number equals
draft version, with the Time Is the Bottleneck files noted
as the outlier to retitle as a follow up.
- "De Sitter has no events" is kept as a classical
idealization, with the quantum thermal temperature noted.

Nothing pushed to GitHub. Nothing deposited to Zenodo. Del must
read this himself before any deposit or publication.
