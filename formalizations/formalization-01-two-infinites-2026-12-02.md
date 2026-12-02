# Formalization 01: Only Two Infinites (Theory 5 of 7, v1)

DRAFT ONLY. NOT FOR DEPOSIT. NOT VERIFIED AS ORIGINAL. CANON DRAFT v1
for this theory.
Del must read this himself before any deposit or publication.
This is the first formalization draft for this theory. There is no
earlier formalization draft for it to replace.

Numbering, to avoid the clash found in Theory 4 v1: the number in
the title is the draft version, 01 means first draft. The theory
number is 5 of 7. Other files are named the same way, so
"Formalization 02 AI Revolution" is the second draft of theory 3,
not theory 2. Where this file refers to another theory, it gives
the theory number and the draft version both, for example "Theory 3
AI Revolution, canon draft v2".

Source paper: Del's Theory of Only Two Infinites: Numbers, Time,
and the Finitude of Everything Else, DOI 10.5281/zenodo.24664975
(concept DOI 10.5281/zenodo.24642517). Latest version DOI
10.5281/zenodo.24704459, v3, 2026-12-01. Paper read in full,
2026-12-02, including Del's own v3 note "A note on my own work".
This formalization is theory 5 of 7 in scope: 1 Collective
Manifestation, 2 Time Is the Bottleneck, 3 AI Revolution, 4 Why It
Will Never Be Good Enough, 5 Two Infinites, 6 UBI, 7 Connected
Universes. Theories 6 and 7 are not covered here.

What this file builds on: ~/workspace/formulizations/
05_two_infinites.md and FORMULAS_CORRECTED_2026-12-01.md section 05,
the formulizations check (formulizations-check-2026-12-01.md, which
found no numeric error in this paper but flagged it as a
conditional classification, not a theorem), Pax walkthrough:
The_Math_Step_by_Step.pdf section 05, read and compared, and the
formulas draft sections 5 and 6 (formulas-all-theories-draft-
2026-12-01.md).

Labels used in this file: Definition, Math result, Reported result,
Open. A Definition is true because of how the terms are set up. A
Math result follows from the stated definitions and assumptions by
the steps shown. A Reported result comes from another paper or
study, as cited in Del's paper, and was not independently rechecked
here. Open means the question is not settled by this file. Nothing
in this file is labelled Proved for a definition. There is no Lean
section in this file: the only Lean checks available would be
calculator checks, and prior formalizations dropped Lean from the
public version when that was all it was. Lean is listed as a to do
in section 9 instead.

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
in section 6. It is not resolved here, and it is not resolved
silently. Del still has to choose a repair.

## Symbols

| Symbol | Plain meaning | Kind |
|---|---|---|
| D | One candidate domain: numbers, time, space, expansion, and so on | Set |
| x prec y | x comes before y in the domain's succession order | Relation |
| End(D) | Endless: for every x in D there is a y in D with x prec y, no maximal element, no last member | Predicate |
| Obs(D) | Observer independent: End(D) is a fact about the structure alone, still true after deleting every mind, counter, and clock | Predicate |
| Irr(D) | Irreducible: End(D) is not borrowed from End(N) or End(T) by an order preserving map | Predicate |
| N | The counting numbers, 0, 1, 2, 3, and on | Set |
| S(n) | Successor of n, S(n) = n + 1 | Function |
| T | Time, modelled as a linearly ordered set of moments with no maximal element | Set |
| t, t star | One moment of time, and one finite moment used as a cutoff | Set member |
| C | The candidate set under examination | Set |
| S(C) | The admitted set: domains in C passing all three tests | Set |
| I_T, I_space | Pass indicators, each 0 or 1, for time and space | Indicator |
| Q(t) | A quantity that grows with time, tested for borrowed infinity | Function |
| a(t) | Cosmic scale factor, the size of the universe at time t | Function |
| e_a(s) | Defect density at depth s, used only in the cross reference to Theory 4 | Density |
| T star | The time of the last fall, in the Connected Universes picture, if one exists | Set member |
| T_last | The last end time across all bubbles, max over i of t_end_i, in the End Variable picture | Set member |

A note on shared symbols across the seven theories. Symbols do
not mean the same thing in every theory, and this file does not
reuse a symbol with a different meaning without saying so. F and
G do not mean the same thing here as in Theories 2, 3, and 4. In
Theory 4, F is total findings and G is genuine findings. In
Theory 3, F_t is public fear and G is loop gain. In this file, F
and G are not used as standalone symbols at all, except inside the
name F_D(C), the fall operator of Theory 7 Connected Universes,
which appears only in section 6 and is labelled there as an
appendix addition, not a symbol in either paper. Tau, written
tau_i, is a tolerance in Theory 7 only, also an appendix addition.
Gamma and epsilon are input coefficients in Theory 3 and do not
appear in this file. Until a shared symbol table is agreed for all
seven formalizations, read every symbol as local to its own file.

A note on appendix additions. The fall operator F(C), Lemmas 1 to
3, Theorems 4, 5, and 8, Corollary 5.1, the predicates End, Obs,
and Irr, and tau_i for tolerance are additions made in the
formulizations repo files 05_two_infinites.md and
06_connected_universes.md. They are not symbols in Del's papers
themselves. This file keeps them because they make the sorting
rule exact, and labels them as appendix additions wherever they
appear. The papers speak in prose; the formulas are the
formalization's, not the papers'.

## 1. The three tests

Definition 1 (endless). End(D) holds when for every x in D there
is a y in D with x prec y. There is no maximal element, no last
member, no final moment built into the thing itself, even in
principle, even given unlimited time and unlimited counters. This
is potential infinity in Aristotle's sense: a process that can
always be continued, not a completed infinite totality sitting
somewhere waiting to be inspected. The paper needs only this
sense, held strictly.

Definition 2 (observer independent). Obs(D) holds when End(D)
is a fact about the structure D alone. Delete every mind, every
counter, every clock. If End(D) dies when the observers die, it
was a feature of the observers, not of the world.

Definition 3 (irreducible). Irr(D) holds when End(D) is not
derived from End(N) or End(T) by an order preserving
parametrization. If a candidate's endlessness is entirely borrowed
from numbers or from time, it is not a third infinity. It is one
of the two, in costume.

Definition 4 (admitted). D is admitted when End(D) and Obs(D)
and Irr(D) all hold. The admitted set is S(C) = {D in C: End(D)
and Obs(D) and Irr(D)}. The paper's claim is that S(C) =
{N, T}, plus space if space is infinite.

Math result 1 (the count formula). With candidate set C =
{N, T, space}, the size of the admitted set is |S| = 1 + I_T +
I_space, where I_T and I_space are 0 or 1 pass indicators.
Numbers contribute the fixed 1. Time and space each contribute
their indicator. The four cases are: space finite and time
endless gives 2, the paper's position; space infinite gives 3;
time with a final moment gives 1; Barbour's timeless physics
gives 1. All four sums were checked live with the Science MCP:
1 + 1 + 0 = 2, 1 + 1 + 1 = 3, 1 + 0 + 0 = 1.

Open O1. The classification is bookkeeping over a chosen
candidate list, under chosen definitions of the three tests. It
is not a theorem classifying every possible domain. A candidate
not on the list is not ruled out by the count. The paper's claim
"nobody has ever produced a third kind" is a claim about the
published record, not a proof that no third kind exists.

## 2. Numbers

Math result 2 (End(N) holds). For every n in N, n is less than
n + 1, and n + 1 is in N. So there is no largest number. The
successor rule is S(n) = n + 1, and (n + 1) minus n = 1 for every
n. Checked live: pycodemath math_verify, "verify (n+1) - n == 1",
VERIFIED symbolic, 32 of 32 sample points. The proof is one
step, and it is the whole proof: the rule cannot stop, because
adding one always produces a number.

Math result 3 (Euclid's primes, worked example). Euclid proved
around 300 BCE that prime numbers are more than any assigned
multitude of primes: from any finite list of primes a further
prime can always be produced. Worked example, checked live:
take the first six primes, 2, 3, 5, 7, 11, 13. Their product
plus 1 is 30031. Pycodemath math_eval gives 30031, and
factorint(30031) gives 59 times 509, certificate VERIFIED, each
factor proven prime, re-multiplied to give the number back.
Neither 59 nor 509 is in the starting list. So the list of
primes cannot be finished. The new prime factors need not be
the number itself: 30031 is composite, and that is exactly
Euclid's point. The argument produces a further prime, not a
new prime number.

Definition 5 (observer independence for numbers). Obs(N) holds
under the successor structure. The successor function S(n) =
n + 1 is definable without reference to observers. Removing
minds does not remove the rule. The words are ours: the symbol
for three is ours, the word three is ours, and both die when
the last speaker dies. But three stones were three before there
was a word for them, and two stars in a binary pair circled each
other for billions of years with no witness, and the pair was a
pair the whole time.

Math result 4 (Cantor does not add a domain). Cantor proved in
1891 that the real numbers are more numerous than the counting
numbers, and that every set is smaller than the set of its
subsets, so the sizes of infinity form an endless hierarchy with
no largest member. The paper's answer is that the claim counts
domains, not sizes. Every one of Cantor's infinities sits on the
numbers side of the ledger. The hierarchy is sizes inside the
numbers domain, not a new kind of domain. Checked live, the
growth that drives it: SymKit limit of 2^n / n as n goes to
infinity is infinity, and pycodemath math_verify, "verify 2**10
== 1024", VERIFIED symbolic. If a critic insists on counting
sizes instead of domains, then time must be recounted by the
same rule, and the honest statement of the thesis in that
vocabulary is: every infinity anyone has ever exhibited is
either mathematical or temporal. The paper accepts that
statement as equivalent to its own.

Open O2 (Irr(N) is asserted, not proved). A relationalist about
number could argue that counting is a temporal activity, reducing
N to T. The paper's answer is the convergence argument: any
counting species gets the same integers, because sooner or later
numbers must be used, to measure the passing of time, distance,
or relative density, and once numbers are used, elementary
arithmetic holds universally. Karl Sabbagh stated the core of it
in 2005. That is evidence against conventionalism, not a proof of
irreducibility. The paper also concedes the Benacerraf debt
openly: Paul Benacerraf pressed the problem of how creatures in
space and time can know anything about objects outside space and
time that can cause nothing. The paper inherits that problem and
does not solve it. Count it as an open debt of the numbers side,
not a hidden one.

Open O3 (fictionalism and formalism). Hartry Field argued in 1980
that mathematics can be understood as a useful fiction. Formalism
treats advanced mathematics as a game with symbols. If either view
is right in its strongest form, numbers are human devices, and
human devices die with humans. The paper answers with the
convergence argument above: a fiction is free, its author could
have written it otherwise, and other cultures write other
fictions. Arithmetic is not free in this way. No culture, and on
Sabbagh's argument no species, gets a coherent arithmetic in
which two and two make five, or in which the primes run out at
some large but final member. That is an argument, not a
measurement, and it stays Open.

## 3. Time

Definition 6 (time). Time is modelled as a linearly ordered set
(T, prec) with no maximal element. For every t in T there is a
t prime in T with t prec t prime. The paper's claim is about
endings, not beginnings. A thing can have a beginning and no end.
A ray in geometry has exactly one endpoint and runs forever in
the other direction. Counting also began, with the first counter,
and the sequence it opened has no last member. Beginning is not
the opposite of infinity in this paper's sense. Ending is.

Math result 5 (standard cosmology). In the standard Lambda CDM
model with a cosmological constant, the future is future
inextendible and has no final moment. The time coordinate extends
without a final moment, and the far future approaches de Sitter
space: a universe with no matter in it at all, no events, no
clocks, nothing happening, and it still has a temporal structure
built into it. The paper states this precisely, and this file
keeps the precision: cosmology supports the statement that the
standard model contains no final moment. It does not, by itself,
prove the metaphysical statement that time passes in a wholly
empty universe.

Open O4 (Obs(T) is a commitment, not a measurement). Obs(T)
holds under Newton's definition of absolute duration: absolute,
true, and mathematical time flows equably without relation to
anything external, and duration persists whether motions are
swift, slow, or none at all. Clocks measure time; they do not
manufacture it. Obs(T) fails under Leibniz's relational
definition: time is an order of successions, instants considered
without the things in them are nothing at all, so an empty
universe has no before and after. The paper takes Newton's side
openly and says plainly that taking it is a commitment, not a
measurement. No instrument detects the flow of time in a void.
The relational alternative has its own cost: it makes the
universe's temporal extent a summary of its contents, so the
question whether time continues after the last event is ruled
meaningless by definition rather than answered.

Open O5 (Barbour). Julian Barbour argued in 1999 that time does
not exist at all, that reality is a collection of configurations,
of Nows, and passage is an appearance. If he is right, time is
not infinite but absent, and the list falls to one. The paper
does not believe the programme has carried physics with it, and
the working cosmology of the field continues to be written in a
time that extends indefinitely. But Barbour is the deepest rival
to the second infinity, and he is not defeated here.

Open O6 (Bousso). Bousso and coauthors argued in 2011 that
eternal inflation predicts that time will end, in the sense that
observers in that framework have a probability of reaching a
cutoff in finite time. The result is contested on its own ground:
the cutoff can be read as a regulator, a device of the
calculation, and on that reading time extends without bound.
This is a contested reading, not a settled result, and it stays
Open.

Open O7 (relativity and the fusion of space and time). In
general relativity, space and time are fused into a single
spacetime. A reviewer will ask how time can be granted its
independence while space is withheld from it, when physics
treats them as one fabric. The paper's answer has two parts.
First, the roles inside the fabric are not symmetric: spatial
directions can be traversed in both senses and may close on
themselves, while the temporal direction in our universe has an
arrow and, in the standard model, no final moment. Second, the
treatment of space is not a denial. It is an open verdict. If
spacetime as a whole is one substance, then the question becomes
which of its aspects carries infinity, and the answer the
evidence currently gives is: the temporal aspect, endless in the
model; the spatial aspect, undecided. The fusion objection
changes the bookkeeping. It does not change the result. Whether
that answer is enough is Open.

## 4. Borrowed infinity

Definition 7 (time borrowed). A quantity Q is time borrowed if
Q is a function Q: T to the nonnegative reals such that for every
finite t star, sup over t before t star of Q(t) is finite, while
sup over all T of Q(t) is infinite only because T has no final
moment. Freeze time at any finite t star and Q is bounded. The
infinity is the infinity of the parameter.

Math result 6 (borrowed infinity is a criterion, not an order
theorem). The repo file presented the borrowed infinity lemma as
if it were a theorem of order theory. It is not. It establishes
local boundedness and global unboundedness. It does not by itself
prove one infinity reduces to another in the order isomorphism
sense. The reduction notion needs Definition 7, and it is, in
the end, a philosophical criterion, not a lemma. Pax section 05
says the same. This file labels it a criterion throughout.

Math result 7 (expansion is time borrowed, worked numbers). In
the standard model, the distance between two far apart galaxies
grows forever. Take the simplest growing form, a(t) = e^{Ht},
with H set to 1 in the worked units. At any finite time it is
finite: SymKit evalf gives e^{10} = 22026.4657948067, and
e^{100} = 2.68811714181614 times 10^{43}. Both finite, however
large. The limit as t goes to infinity is infinity, SymKit limit
of exp(t) is infinity. The integral from 0 to 10 of e^t dt is
e^{10} minus 1, about 22025.465794806717, checked live with
pycodemath math_eval, certificate VERIFIED by cross check
against independent quadrature, error estimate 9.74e-28. The
cross check with the Science MCP agrees: science math_eval
gives exp(10) = 22026.465794806718, the same number to the
digits shown. So expansion passes the first two tests, no end in
principle and no observer required, and fails the third. The
separation is unbounded only across unbounded time. At every
moment its value is a finite number of units, and if time had a
final moment, the separation would have a largest value on the
same day. Its endlessness is the endlessness of time, expressed
as a distance, and its values are numbers.

Math result 8 (the finite counts). The famous figure of 10 to
the 500th power, from string theory, is a count of possible
universes: a lower bound on the distinct vacuum states the theory
allows, since revised upward in some counts to around 10 to the
272,000th power (Taylor and Wang, 2015). Possibilities are not
things. A catalogue of possible chairs is not a pile of chairs.
Checked live: pycodemath math_eval gives 10^{500} as a 501 digit
integer, finite. The ratio of the two counts is 10^{272000} over
10^{500} = 10^{271500}, checked live: science math_eval gives
272000 minus 500 = 271500. A bigger finite number is still a
finite number. The multiverse as a list of possibilities belongs
on the numbers side of the ledger, and it proves the point
instead of breaking it. Eternal inflation, taken at its
strongest, exhibits the two infinities working together: an
endless process is endless in time, and its products, at any
moment, are a multitude, and a multitude is a number.

Math result 9 (the rest of the challengers, classified).
Entropy and change are time borrowed: they are functions of t
and presuppose succession. Divisibility is number borrowed: the
continuum is the real numbers, and "between any two points there
is another" is the density of the reals. Possibility, in the
actualist treatment, is number borrowed: possibilities are
descriptions, descriptions are countable structures, and
countable structures are numbers. Possibility, in David Lewis's
concrete plurality, is number borrowed plus time borrowed: a
multitude of spacetimes, each with its own time. God, if
eternity means everlasting duration, is time borrowed. God, if
eternity means timelessness, is outside the scope of a paper
about the universe and what it contains. The mathematical
universe, Max Tegmark's view that all mathematical structures
exist physically, is number borrowed in this paper's sorting:
the catalogue of possible universes is not a warehouse of actual
ones, and mathematical existence does not drag physical
existence behind it. A reader who accepts Tegmark's premise
should translate the thesis into his vocabulary, where it becomes
a claim about which structures are realised, and there the two
disagree. That disagreement is noted, not papered over.

Reported result 1 (the physical world ends). Galaxies end by
quenching, the shutdown of star formation, after which a galaxy
births no new stars and fades as the ones it has burn out. Stars
burn out. Planets are ground down, swallowed, or frozen. Fred
Adams and Greg Laughlin mapped this future in The Five Ages of
the Universe in 1999: the era of stars ends at around 10 to the
14th power years, black holes are gone by around 10 to the 100th
power years, and the final era is an infinitely long decline
toward equilibrium. The decline is long. The things in it are
finished. These are the paper's figures as cited, not
independently rechecked here.

Reported result 2 (space, the open seat). The observable universe
is finite. The whole universe's spatial extent is unknown. The
Planck collaboration's 2018 results measure the curvature of
space as consistent with flat, with the curvature density at
0.001 plus or minus 0.002, and no measurement with error bars can
ever certify a curvature of exactly zero. Flatness, in any case,
does not decide size: a flat space can be infinite like a plane
or finite like a torus, closed without curvature. Joseph Silk,
asked whether we may ever know if the universe is finite or
infinite, answered that we may never know. Di Valentino,
Melchiorri, and Silk reported in Nature Astronomy that the Planck
data on their own prefer a closed, hence finite, universe at high
confidence, in tension with other measurements. Checked live,
the Planck interval arithmetic: science math_eval gives 0.001
minus 0.002 = minus 0.001, and 0.001 plus 0.002 = 0.003, so the
interval [minus 0.001, 0.003] contains 0, which is why the
measurement is consistent with flat. Del's own belief, stated
in the paper, is that space is finite too. That is held as a
belief, not as a result. The seat stays formally open, because a
seat on this list is awarded by proof and not by conviction.

Open O8 (Lewis's fork). The reduction of possibility stands if
possibilities are descriptions, and falls if they are concrete
worlds. Lewis buys his third infinity by multiplying concrete
universes beyond all observation. The paper declines the
purchase, and flags the disagreement as a genuine fork in
metaphysics rather than a settled point. The reader who follows
Lewis should read the list as two plus his.

Open O9 (Sewell's mirror). Kip Sewell published Forever Finite
in 2023, arguing that infinity is not a coherent property of
anything real: not of number sets, not of space, not of
successions in time, not of possibilities. The paper answers on
the definition: its claim never asks infinity to be a property
of a completed thing. It asks only for the absence of an end:
no last number, no final moment. To defeat that, the finitist
must show that the successor rule can fail, that there is a
number after which addition of one is impossible in principle,
or that the succession of moments can be shown to terminate by
logic rather than by physical contingency. Nothing in the
finitist literature the paper has read attempts the first,
because arithmetic is the ground the finitist himself stands
on. Whether that answer is enough is Open.

## 5. The classification table

| Candidate | End? | Observer independent? | Irreducible? | Verdict |
|---|---|---|---|---|
| N | yes | yes | asserted | Admitted |
| T, standard cosmology | yes | Newtonian yes, relational no | asserted | Admitted, with commitment |
| Space | unknown | yes if infinite | unknown | Open seat |
| Expansion | yes, but as a(t) | yes | no, Math result 6 | Reduced to T |
| Entropy and change | yes | yes | no | Reduced to T |
| Divisibility | yes | yes | no | Reduced to N |
| Possibility, Lewis | yes | yes | no | Reduced to N plus T |
| Possibility, actualist | yes | yes | no | Reduced to N |
| God, everlasting | yes | yes | no | Reduced to T |
| God, timeless | not applicable | not applicable | not applicable | Outside scope |
| Mathematical universe | yes | yes | no | Reduced to N |

Math result 10 (size of the list, Theorem 7 in the repo file).
If space is finite: |S| = 2. If space is infinite: |S| = 3. If
time has a final moment: |S| = 1. If Barbour is right: |S| = 1.
These follow immediately from the table and Definitions 1 to 4,
once the indicators are assigned. The work is in assigning the
indicators, and that work is not done by this file. The theory's
strength is that its open seats are named exactly: prove space
infinite, or prove time has a final moment, and the count
changes.

## 6. The contradiction with Connected Universes

This section is the most important in the file. Read it before
anything else is published from either paper.

Definition 8 (the two claims). Connected Universes, Theory 7,
asserts CU: when the last universe falls, no change remains, and
time ends. Only Two Infinites asserts TT: time has no final
moment, T has no maximal element.

Math result 11 (Theorem 8 in the repo file, the contradiction
is real). CU implies not TT. Let T star be the time of the last
fall. CU says no change remains after T star and that time ends
there. A final moment is precisely a maximal element of T. TT
says T has no maximal element. Contradiction. The fall operator,
the lemmas, and the group condition used to prove the cascade in
Theory 7 are appendix additions in 06_connected_universes.md,
not symbols in the Connected Universes paper itself, and they are
not needed for this result: the contradiction is between the two
papers' plain claims, and it holds whatever the cascade details
are.

Reported result 3 (Del's own v3 note). Del added a note to Only
Two Infinites v3, section "A note on my own work", after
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

Open O10 (the repairs, Del still has to choose). Four repairs
were listed in the repo file and in the formulas draft. None is
adopted here. Del needs to choose one, or state a fifth.

R1, local time. CU's "time ends" is the time of the multiverse's
contents, not a global parameter. TT is about the global
parameter. Then both can be true, but CU's phrase "absolute
nothing" must be weakened. Cost: CU loses its strongest sentence.

R2, conditional cascade. CU describes what happens if a first
collapse occurs; TT describes the actual universe. If no collapse
occurs, no contradiction. CU should mark the cascade as
conditional. Prior work judged R2 the cleanest, because CU is
already trigger agnostic and requires a first collapse. Stating
the cascade as conditional removes the contradiction without
touching TT. Cost: CU becomes a conditional claim, and its
predictions need the trigger stated in advance.

R3, emergent time. If time is emergent from change, CU's ending
is the end of the emergent temporal order, not a final moment in
a prior time. TT's subject is then different. Cost: TT's time
and CU's time are no longer the same thing, and both papers
would need to say which time they mean.

R4, withdraw one. One paper drops its unrestricted claim. Either
TT restricts its claim to the actual universe's future, or CU
restricts its claim to the multiverse's contents. Cost: one of
the two theories gives up a sentence it currently states
without qualification.

This file does not pick one for Del. R2 was judged cleanest in
prior work, and that judgement is recorded here, not adopted.
Until Del chooses, both papers stand as written, with the
contradiction on the record, and neither theory can be deposited
as part of a consistent set with the other.

Open O11 (the End Variable, and whether time ends with the last
change). Del raised this himself on 2026-11-30: if all universes
end, there is no more time and no species to make time, and the
same for numbers, no species to make a number. He said he never
accounted for the variable of a universe ending, and then the
rest doing so too. In symbols from the formulas draft: if all
bubbles end, t_end_i is finite for all i, and the last end is
T_last = max over i of t_end_i. Then the question is: does T
continue after T_last with no clocks reading it, or does T end
at T_last. Either T continues, T_last is not maximal in T, and
time is empty after T_last, or T ends, T_last is maximal in T,
and time is zero after T_last. Only Two Infinites holds only as
empty time in the first case, and falls in the second. This is
the same fork as the CU contradiction, seen from the other side:
Newton's empty time survives the last change, Leibniz's
relational time does not. It is also the question behind Del's
later sharpening, still unconfirmed, that time keeps going even
if the world ends, and humans invented time labels such as
minutes and hours as a measurement, like inches or centimeters,
while counting may be universal. That sharpening is not part of
this formalization until Del confirms it.

## 7. Falsification conditions, formalized

1. Produce a third domain passing all three tests. Space is the
standing candidate; a settled demonstration of spatial infinity
would do it. So would a successful defence of Lewis's concrete
plurality, accepted on grounds independent of the taste for
parsimony. So would any physical magnitude shown to be actually
unbounded in a way that is neither a count nor a duration.
2. Break numbers. Show that the successor structure of the
numbers is a human convention that could coherently have been
otherwise, and explain the convergence of arithmetic across
cultures and, prospectively, other species, away.
3. Break time. Show that time has a final moment, not as a
contested reading of a cutoff in one inflationary framework but
as a settled result, and the second infinity falls. Show, with
Barbour, that time does not exist at all, and it falls further.
4. Collapse the two into one. Show that duration is nothing but
a count of changes, and counts nothing but numbers. Then the
list is one, and the one is numbers. The paper names this as
the deepest single threat to the pairing, and does not believe
the relational reduction succeeds, for the reasons Newton gave.

## 8. Live check log

Gateway 127.0.0.1:8931/mcp, 14 backends, 168 tools, 2026-12-02.
Gateway was up at the start of this task. No tool disagreed with
any other tool on any number.

- pycodemath math_verify, "verify (n+1) - n == 1": VERIFIED
symbolic, 32 of 32 sample points. Successor rule.
- pycodemath math_eval, "2*3*5*7*11*13+1": 30031.
pycodemath factorint(30031): 59 times 509, certificate VERIFIED,
each factor proven prime, re-multiplied to give the number back.
Euclid worked example.
- pycodemath math_verify, "verify 2**10 == 1024": VERIFIED
symbolic. Cantor growth, small case.
- pycodemath math_eval, "10**500": a 501 digit integer, finite.
- science math_eval, "272000 - 500": 271500. Ratio of the two
multiverse counts is 10^{271500}. Pycodemath refused the direct
power 10^{272000} as too costly, over 200,000 bits, so the ratio
was checked by exponent subtraction instead, which is the exact
arithmetic the ratio needs.
- SymKit limit, exp(t) as t goes to infinity: infinity.
- SymKit limit, 2^n / n as n goes to infinity: infinity.
- SymKit evalf, exp(10): 22026.4657948067. Science math_eval,
exp(10): 22026.465794806718. Same number, two tools agree.
- SymKit evalf, exp(100): 2.68811714181614 times 10^{43}.
Finite.
- pycodemath math_eval, "integrate exp(t) dt from 0 to 10":
e^{10} minus 1, about 22025.465794806717, certificate VERIFIED by
cross check against independent quadrature, error estimate
9.74e-28. One pycodemath call failed first on a malformed
integrate command; retried in the correct form and worked.
- science math_eval, "1 + 1 + 0": 2. "1 + 1 + 1": 3. "1 + 0 + 0":
1. Seat count cases.
- science math_eval, "0.001 - 0.002": minus 0.001. "0.001 +
0.002": 0.003. Planck curvature interval contains 0.

## 9. Open items

O1. Candidate list exhaustiveness. The classification covers the
candidates on the list, not every possible domain.
O2. Irr(N) asserted, not proved. Counting may reduce to time.
Convergence is evidence, not proof. Benacerraf debt open.
O3. Fictionalism and formalism not defeated, only answered by
the convergence argument.
O4. Obs(T) is Newton's commitment, not a measurement. Leibniz's
relational definition gives the opposite verdict.
O5. Barbour's timeless physics not defeated. If right, the list
falls to one.
O6. Bousso's time ending reading contested, not settled.
O7. Relativity fusion objection answered in the paper, not
proved. Which aspect of spacetime carries infinity is Open.
O8. Lewis's concrete plurality is a genuine fork. The reduction
stands only if possibilities are descriptions.
O9. Sewell's finitist mirror answered on the definition, not
refuted. The successor rule failing is the bar, and it has not
been met.
O10. CU contradiction repair, R1 to R4, Del still has to choose.
Until he does, Theories 5 and 7 cannot both be deposited as a
consistent set.
O11. End Variable: does time continue empty after T_last, or end
at T_last. Same fork as O10, seen from the other side.
O12. Space seat open. Del believes space is finite, but belief
is not a result, and the seat is awarded by proof.
O13. Lean to do only. No Lean proof is claimed in this file. A
Lean check of the successor rule, S(n) = n + 1 with no maximal
element, is a candidate for a small real proof once Mathlib is
installed, since the natural number successor is in Lean's core.
Not attempted here, because Mathlib is not installed and no
claim is made without it.
O14. Del's later sharpening, time keeps going even if the world
ends, and time labels as human measurement, is unconfirmed and
not part of this formalization.

## 10. Draft choices Del needs to confirm or change

1. The classification is stated relative to candidate set C =
{N, T, space}, with time and space carried as conditional
indicators. A different candidate set gives a different count.
2. Potential infinity, no last member and no possible stop, is
the sense of infinity used throughout. Completed infinite
totalities are not claimed.
3. Borrowed infinity is labelled a criterion, not an order
theorem, following Pax section 05 and the formulizations check.
4. The CU contradiction is presented unresolved, with repairs
R1 to R4 listed and R2 recorded as judged cleanest in prior
work, not adopted. Del chooses.
5. The End Variable question, empty time after T_last versus
time ending at T_last, is left Open, linked to O10.
6. Symbols are local to this file. The shared symbol table
across all seven formalizations is proposed, not yet agreed.
F, G, tau, gamma, and epsilon mean different things in
Theories 1 to 4, and this file avoids them except where labelled
as appendix additions.
7. Worked numbers, uniform expansion with H = 1, the Euclid
example with the first six primes, the 10^{500} and 10^{272000}
counts, are illustrations and Reported results, not
measurements by this file.

## 11. What changed versus the repo file

The repo file 05_two_infinites.md already had the classification
right, and this file keeps it. What changed: the borrowed
infinity lemma is relabelled a criterion, not a theorem, per Pax
section 05 and the check file. The seat count is written with
explicit conditional indicators and all four cases checked live.
The Euclid argument gets a worked example with live verified
factorization. The expansion claim gets worked numbers with two
tools agreeing. The Planck curvature interval is checked live.
The v3 note is quoted in full from the paper Del read, and the
contradiction is given its own section with all four repairs and
no repair adopted. The End Variable is linked to the
contradiction explicitly. The Lean section is dropped, per the
pattern in prior formalizations when Lean is only a calculator
check. No numeric error was found in the repo file for this
paper, and none is claimed here. The gaps are philosophical, not
arithmetical: Irr(N) asserted, Obs(T) a commitment, space open,
CU contradiction unresolved.

Nothing pushed to GitHub. Nothing deposited to Zenodo. Del must
read this himself before any deposit or publication.
