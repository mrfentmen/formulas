# Formalization 01: UBI Will Come Eventually (Theory 6 of 7, canon draft v1)

DRAFT ONLY. NOT FOR DEPOSIT. NOT VERIFIED AS ORIGINAL. CANON DRAFT v1
for this theory.
Del must read this himself before any deposit or publication.
This is the first formalization draft for this theory.

Numbering scheme used in this file, and proposed for all seven
files: the number in the title is the draft version. 01 means
first draft. The theory number is given separately, 6 of 7.
The Time Is the Bottleneck files are the one exception to this
scheme: that theory's first draft is titled "Formalization 02"
and its second draft "Formalization 03", with the second draft
headed "canon draft v1". Under the scheme used here those two
files should be retitled Formalization 01 and Formalization 02.
That retitling is a follow up item, not done here, and no other
file is edited in this draft.

Source paper: UBI Will Come Eventually, DOI 10.5281/zenodo.24703046,
2026-12-01, 13 pages. Paper read in full, 2026-12-02.
This formalization is theory 6 of 7 in scope: 1 Collective
Manifestation, 2 Time Is the Bottleneck, 3 AI Revolution, 4 Why It
Will Never Be Good Enough, 5 Two Infinites, 6 UBI, 7 Connected
Universes. Theory 7 is not covered here.

What this file builds on: ~/workspace/formulizations/10_ubi.md
and FORMULAS_CORRECTED_2026-12-01.md section 10, the
formulizations check (formulizations-check-2026-12-01.md, errors
E14 and E15), the addendum formulizations-addendum-e13-e15-
2026-12-01.md, Pax walkthrough: The_Math_Step_by_Step.pdf
section 10, and the formulas draft section 10
(formulas-all-theories-draft-2026-12-01.md).

Labels used in this file: Definition, Assumption, Math result,
Argument, Model result, Reported result, Open. A Definition is
true because of how the terms are set up. An Assumption is a
position adopted, not proved. A Math result follows from the
stated definitions and assumptions by the steps shown. An
Argument is reasoning that is not a mathematical proof. A Model
result is a conditional consequence of a stated model. A
Reported result comes from another paper, study, or report, as
cited in Del's paper, and was not independently rechecked here.
Open means the question is not settled by this file. Nothing in
this file is labelled Proved for a definition. There is no Lean
section in this file: the only Lean checks available would be
calculator checks, and prior formalizations dropped Lean from the
public version when that was all it was. Lean is listed as a to
do in section 11 instead.

## The idea in plain words

When anyone can build a working copy of an expensive product in
about a day, by describing it to an AI and reverse engineering
the original, the product stops being scarce. Copies spread two
ways: shared on GitHub as free open source programs, or built
privately, one per person, with no download needed at all. The
companies that sold the originals bleed, first in what the
market expects, which is already documented, and then, the
theory predicts, in revenue itself. Their only escape is to
pivot into AI products, which feeds the same cycle. Governments
will either try to control AI outright or conclude that they
cannot, because the capability is too widely distributed to
contain. On both roads the endpoint is the same: a universal
basic income, because production carried out by individuals
cannot be taxed, licensed, or employed the way company
production was, and distribution is the only job the state has
left. It will still take a few hundred years, because the
brakes are not money and not capability. The brakes are private
money aimed at winning the race, incumbents resisting on the
way down, an adoption shift that moves one generation at a
time, and a bleed too gradual to force any single crisis.

The honest split in this theory, and the whole point of this
formalization, is this: the arithmetic proves that something
must adjust when the tax base in the layer thins. It does not
prove that the adjustment is UBI. UBI follows only if the
other instruments are closed off. That closure is a political
premise, Premise P, and Del still needs to state it as a
premise. It is Open in this file, section 6.

This is not the job loss version of UBI. In the usual version,
machines take the jobs inside companies, so people have no
income, so the state must replace the income. In this theory,
production itself leaks out of companies, into the hands of
the same people, at near zero price. The state's problem is
worse than unemployment: the institutional shape it was built
to tax and govern is dissolving. UBI follows from that
dissolution, not merely from job loss, and it follows even in
scenarios where total human work stays plentiful, because
plentiful unpaid and untaxed production still leaves the state
with nothing to hold in the layer where the production moved.

## Symbols

| Symbol | Plain meaning | Kind |
|---|---|---|
| p | Price the incumbent charges | Price |
| c | Marginal cost of the original | Cost |
| F | Fixed cost of the incumbent | Cost |
| D(p) | Demand for the original at price p | Demand |
| Pi | Profit of the incumbent in the layer | Money |
| k | Cost of building a clone, about one day of one person's labour | Cost |
| c_switch | A customer's cost of switching to the clone | Cost |
| q | Clone quality relative to the original, in [0, 1] | Quality |
| s(q) | Share of use cases for which the clone is good enough, in [0, 1], increasing in q | Share |
| a(t) | Adoption of clones at time t, in [0, 1] | Share |
| D_r(p, t) | Residual demand for the original: what is left after clones take their share | Demand |
| R | Incumbent revenue in the layer, R = p D_r | Money |
| W | Wage bill in the layer | Money |
| L | Employment in the layer | Count of jobs |
| tau_c, tau_w, tau_s | Tax rates on profit, wages, and sales | Rate |
| B_layer | Tax revenue from this layer | Money |
| B_other | Tax revenue from all other bases: land, consumption, capital, the AI, hardware, and energy layer | Money |
| G | Other government spending | Money |
| U | UBI per person | Money |
| Pop | Population | Count of people |
| r | Logistic adoption rate, per year | Rate |
| t0 | Logistic midpoint: the time when a(t0) = 0.5 | Time |
| t90 | Time when adoption reaches 90 percent | Time |
| Premise P | Political closure: the other budget instruments are unavailable or exhausted | Premise |
| C_act | One off cost of acting now, in the proposed delay model | Cost |
| C_wait(t) | Cost per period of waiting, in the proposed delay model | Cost |
| delta | Discount factor per period, in (0, 1), in the proposed delay model | Rate |

A note on shared symbols across the seven theories. Symbols
do not mean the same thing in every theory, and this file does
not reuse a symbol with a different meaning without saying so.
F here is fixed cost, not fear as in Theory 3. G here is
government spending, not genuine findings as in Theory 4.
P is not used for population here, to avoid clashing with
Premise P; population is Pop, and the repo file used P for
population. r here is an adoption rate, not resistance as in
Theory 3. tau here is a tax rate, not a tolerance or a time
measure as in Theories 2 and 5. A shared symbol table across
all seven formalizations is proposed as a draft choice, section
12, not yet agreed.

## 1. The engine: a clone that is good enough

Definition 1 (engine condition). The engine fires for a given
customer when the total cost of switching is less than the
price of staying, and the clone is good enough for that
customer's use case:

k + c_switch < p.

Plain words: if building a copy costs less than paying the
subscription, and the copy does the job, the customer has no
reason to keep paying. The paper's scenario is k about 0, one
subscription already owned, and s(q) large for ordinary work:
resizing, masking, color correction, compositing, the tasks
that fill most seats in most offices. The clone does not need
to equal the original. It needs to be good enough for the
large share of users whose work is ordinary. A product does
not have to lose its best customers to bleed. It has to lose
its average ones.

Definition 2 (residual demand). Let D(p) be demand for the
original at price p. With adoption a(t) and good enough share
s(q), residual demand is:

D_r(p, t) = (1 - a(t) s(q)) D(p).

Math result 1 (price collapse). If a free clone with s(q) > 0
is available, residual demand is strictly decreasing in
adoption, and at a = 1, D_r = (1 - s(q)) D(p). If s(q) = 1,
residual demand is zero at any positive price.

Proof. Immediate from Definition 2: D_r falls as a rises,
because the factor (1 - a s(q)) falls. At a = 1 the factor
is (1 - s(q)). If s(q) = 1 the factor is 0. End of proof.

Worked example, checked live. Take a = 0.9 and s(q) = 0.8.
Then 1 - a s(q) = 1 - 0.72 = 0.28. Residual demand is 28
percent of D(p). Science math_eval: (1 - 0.9 * 0.8) = 0.28.
With D(p) = 100 units, D_r = 28 units. Science math_eval:
100 * 0.28 = 28. At a = 1 and s(q) = 0.8, D_r = 0.2 D(p).

Argument 1 (the two spreads). Copies travel two ways at
once. The public spread: the clone is pushed to GitHub,
others use it, fix it, and add the tools they need. The
private spread: each person builds their own, shaped to
their own habits, with no download needed at all. There is
no store to close, no repository to seize, no single project
to sue. Between them, the paid original is squeezed from both
sides: it must compete with free on price and with personal
on fit, while carrying the costs of a large company. This is
an argument, not a Math result: whether the crowd arrives
and polishes the clone, at the scale and speed the theory
needs, is a prediction, Prediction P1, section 9. The paper
is honest about this: the public communities of these clones
are weeks old.

Argument 2 (GIMP is not a counterexample, but it is a
warning). GIMP has been a free Photoshop alternative since
1995. For thirty years it did not displace Photoshop. The
paper's answer is that GIMP was built slowly by volunteers
from a blank page, and it never copied Photoshop's interface,
so every Adobe user who tried it faced a painful relearning.
The moat was never the code. The moat was the years of
accumulated polish and the muscle memory of millions of users.
Vibe coding attacks exactly that moat: the clone starts from
the original's design, copies the interface deliberately, and
reaches polish through a crowd that starts from a working
product instead of a blank repository. This is an argument
about why the past does not settle the future. Its status is
prospective. The one documented clone has copied the design
and the interface. It has not yet delivered the polish, and
it still cannot open the original's files. The theory stands
or falls on whether the polish arrives.

Reported result 1 (the engine has fired once, at the expert
end). In October 2026 a developer named Brandon Thomas, an
experienced engineer with a team and a funded company, used
Claude to reverse engineer the Creative Cloud applications
and released free open source clones of seven of them,
including a Photoshop clone called PhotoCraft, written in
Rust, with the interface copied closely enough that reviewers
could use it immediately. The project gathered tens of
thousands of GitHub stars. An HSBC analyst downgraded Adobe
stock in part because of it. Thomas is not the novice in the
paper's scenario, and his clones are early and buggy, unable
even to open Photoshop's native files. What is documented is
the direction, the motive, the distribution channel, and a
bank moving a stock rating because of a free clone. The
engine is real. Its democratization is the part still in
progress. This is a Reported result from the paper's own
sources, Dent 2026 and Barchart 2026, not independently
rechecked here.

Open O1 (the novice). The paper's central scenario, an
eighteen year old novice building a working Photoshop clone
alone in twelve hours, is still a scenario. Nothing in this
file claims he has already been found.

## 2. The bleed: revenue falls, expectations fall first

Definition 3 (revenue). Revenue in the layer is:

R = p D_r.

Math result 2 (revenue log derivative). If R > 0, then:

dR / R = dp / p + dD_r / D_r.

Proof. R is a product, p times D_r. The log derivative of a
product is the sum of the log derivatives. End of proof.
Checked live: science calc_differentiate on R = 100 p (1 - a s)
with respect to a gives -100 p s, the demand part falling
with adoption. The derivative identity itself is the product
rule, and pycodemath math_verify on the residual demand
identity (1 - a s) == 1 - a s is VERIFIED symbolic, a
tautology check on the form, not a check of the economics.

Argument 3 (the bleed is gradual). Revenue R = p D_r falls
even if p is held constant, because D_r falls. That part is
a Math result from Definition 2 and Definition 3. The
paper's further claim, that if the incumbent cuts p to
compete, revenue falls faster, is NOT general, and this file
does not repeat it as a Math result. Cutting p raises D(p)
if demand slopes down, so the net effect on R depends on
the shape of the demand curve. What follows without extra
assumptions is only the split in Math result 2. Pax section
10 makes the same correction.

Reported result 2 (Adobe, the named example). As of late
2026, Adobe's revenue is still growing at double digit
rates, roughly 13 percent in its fiscal third quarter, to
6.76 billion dollars. Its stock is down roughly 30 percent
in 2026 and more than half from its 2021 peak, its valuation
multiple has compressed, and a procession of major banks has
downgraded it, citing AI threats to its pricing power and
its per seat model, with one downgrade naming the free
clones directly. The bleed, so far, is in expectations and
in growth rates. The theory predicts it reaches revenue as
adoption completes. That prediction is stated as a
prediction, Prediction P2, section 9, and the paper says
plainly that on current evidence P2 is unproven, not
confirmed. These are the paper's numbers, not independently
rechecked here. Arithmetic on them, checked live: 13 percent
of 6.76 billion is 0.8788 billion, science math_eval
0.13 * 6.76 = 0.8788. At the same 13 percent growth, next
quarter revenue would be 6.76 * 1.13 = 7.6388 billion,
science math_eval. That is arithmetic on the reported
figure, not a forecast.

Argument 4 (the pivot feeds the cycle). The incumbents can
cut prices, which concedes the scarcity is gone; sue, which
works against named projects and does nothing against a
million private builds; or pivot, stop defending the old
product and become AI companies themselves, selling the
models, the agents, the generative services, the worker
rather than the tool. The paper's claim is that the pivot is
real and also a retreat: each company that pivots abandons
the ground the theory says is being lost, and moves onto
ground where it competes with the model makers, with every
other pivoting incumbent, and with the same free building
available to everyone. The pivot does not break the cycle.
The pivot is the cycle, seen from inside the companies.
This is an argument, not a Math result. Reported result 3:
the software industry spent early 2026 in a panic about
exactly this, losing over a trillion dollars of market value
in a few months on the fear that AI agents would replace
software, and the analyst consensus that emerged was that
companies would transform, per seat pricing giving way to
agents and outcome based pricing, PitchBook 2026. That is
the paper's source, not independently rechecked here.

Open O2 (separating the bleed from the business cycle).
Prediction P2 requires revenue to decelerate tracking the
spread of building fluency, not the business cycle. No
method for that separation is given in the paper. It is
Open.

## 3. The condition: the shift must keep spreading

Definition 4 (the condition). The theory is conditional on
a shift still underway: more people moving toward AI,
learning to use it to build, learning GitHub, learning to
reverse engineer the products they used to rent. If that
shift stalls, the theory stalls with it.

Argument 5 (literacy, not a product launch). Literacy did
not transform the world the year the printing press
appeared. It transformed the world as the share of people
who could read climbed, cohort by cohort, until a society
of readers existed and everything built for illiteracy had
to be rebuilt. The paper's claim is that building fluency
spreads the same way. This is an analogy, labelled as one.
It does not prove the rate. The rate is modelled in
section 7.

Reported result 4 (one vendor survey). A survey of one
software platform's customers in late 2025 found a third
had already replaced at least one purchased tool with
something they built themselves, and most expected to build
more. That is a vendor's survey of its own customers and
should be weighted as such. The direction matches the
PhotoCraft case and the analyst reports: building is moving
from a profession to a general skill. This is a Reported
result from the paper, not independently rechecked here,
and it is one survey, not a measurement of the population.

Open O3 (what counts as fluency). No threshold is given
for "building is a mass skill". Prediction P2 needs one:
a stated share of the population able to build a working
clone in a day, measured, not asserted.

## 4. The fork: control or admission, same destination

Definition 5 (the fork). The state faces two roads. Road
one is control: license the AI, restrict who may access the
strong models, require permission to train, to distribute,
to build. Road two is admission: the capability is too
widely distributed to contain, models run on home hardware,
knowledge of how to build is published, mirrored, and
translated, and every control leaks.

Argument 6 (the fork decides the route, not the
destination). Road one delays the shift and criminalizes
some of its participants, and historically that is worth
decades. But control is aimed at chokepoints, and the whole
development described in this paper is the disappearance
of chokepoints: building needs no factory, distribution
needs no store, and the second spread needs no distribution
at all. A licensing regime can govern the frontier labs. It
cannot practically govern a population that has learned to
build. So road one, pursued honestly, eventually arrives at
road two's conclusion, by exhaustion if not by insight.
This is the paper's central fork argument, labelled as an
argument, not a Math result. Its key premise, that the
private build spread does not need the frontier, is stated
in the paper as an argument with the status of an argument,
and it is one of the places the coming decade will grade
this paper.

Argument 7 (the frontier objection, answered in the paper).
Frontier models and large scale compute do have
chokepoints. A handful of laboratories train the best
models, a handful of companies fabricate the chips, and a
state can govern both, and at the edges already does. If
the spread needed the frontier, the fork would be real and
control could win it. The paper's answer is that the private
build spread runs on yesterday's models and on open
weights, tools a generation behind the best, already
downloaded, mirrored, and published, and already sufficient
for the work this paper describes, because copying the
surface of a finished product is not frontier work.
Governing the frontier can slow the spread and degrade its
tools. On the paper's account it cannot close it.

Reported result 5 (control is already being tried). The head
of the largest AI lab proposed a licensing agency to the US
Senate in 2023, licensing frameworks were drafted the same
year, and what has actually arrived so far is the weaker
family of controls: notification duties in the European
Union, filing systems in China, transparency laws in
California and New York, export controls on chips and model
weights, and at least one occasion in 2026 where a commerce
department ordered a lab to cut off foreign access to a
model and the lab complied within hours. These are the
paper's reports, not independently rechecked here.

Open O4 (does control close the private spread). The paper
argues it cannot. No measurement of leakage rates, mirror
counts, or home hardware capability is given. It is Open,
and Prediction P3, section 9, stakes the fork's ordering
on it.

## 5. The tax base: what the arithmetic does prove

Definition 6 (tax base in the layer, corrected, E14).
Government revenue from the layer is:

B_layer = tau_c max(Pi, 0) + tau_w W + tau_s p D_r,

where Pi is profit, W the wage bill, tau_c, tau_w, tau_s
the tax rates. The layer also provides employment L.

The max matters. The as written file used tau_c Pi, which
would be negative on losses, and that is wrong: a firm with
negative profit pays no profit tax on the loss. It may also
exit, or carry losses forward. The corrected file uses
tau_c max(Pi, 0). This fix was already in
FORMULAS_CORRECTED_2026-12-01.md section 10, and this file
uses the corrected form.

Math result 3 (conditional erosion). If a goes to 1 and
s(q) goes to 1, and taxable profit, wages, and taxable
sales in the layer all shrink toward zero, then B_layer
goes to 0 in the layer, and employment L goes to L_min,
the residual service and support layer.

Proof. Each term in Definition 6 is tau times a base. If
max(Pi, 0) goes to 0, W goes to 0, and p D_r goes to 0,
then each term goes to 0, so their sum goes to 0. End of
proof.

The condition is the whole point. "Each term is
proportional to D_r" is not established by the definitions,
and this file does not claim it. Profit and wages could in
principle survive by other routes: the firm could pivot
inside the layer, sell services, or keep a premium tier.
The limit argument needs explicit behaviour for wages and
profit, and exit rules, and those are not in the paper.
So Math result 3 is conditional on all three terms
shrinking at once. The antecedent is an assumption about
all three terms, not a consequence of adoption alone.
Pax section 10 makes the same point.

Definition 7 (state budget). The state must satisfy:

G + U Pop <= B_layer + B_other,

where G is other spending, U the UBI per person, Pop the
population, B_other other tax bases: land, consumption,
capital, the still taxable AI, hardware, and energy layer.

Math result 4 (the arithmetic conclusion). If B_layer goes
to 0 and B_other does not grow, then the state must either
cut G, raise new revenue, or run deficits. Something must
adjust.

Proof. The budget identity in Definition 7 has a fixed
left side if G, U, and Pop are held, and a shrinking right
side. Some term must change to restore the inequality.
End of proof.

Math result 5 (UBI is not entailed). B_layer going to 0
alone does not imply U > 0. Any of the following satisfy
the budget identity:

1. raise tau_c, tau_w, tau_s on the remaining bases;
2. tax land, consumption, capital, or the AI, hardware,
   and energy layer;
3. cut G, austerity;
4. borrow;
5. introduce UBI, funded by any of the above.

Proof. The budget identity is one equation in several
instruments. U is one free variable among many. Choosing
U > 0 is one solution, not the only solution. End of
proof.

This is the paper's main formal gap, and it is stated
plainly here, not hidden. The prose says "UBI is what is
left" and "distribution is the only job the state has
left". The arithmetic says only that some instrument must
change. To get UBI, the theory needs an additional premise,
Premise P, section 6.

Argument 8 (the layer that thins). People in that world
still buy things: AI subscriptions, hardware, energy,
connectivity. That layer remains taxable and goes on
employing people, and the theory claims nothing about it.
The claim is about the layer that used to charge for
finished programs. That layer thins toward nothing, and
software is simply where it thins first and furthest. The
tax base thins because the transactions in that layer are
not happening in taxable forms. The distribution system
thins because the jobs that carried income to households
are not being created by the production that replaced them.
This is an argument about which layer is affected, and it
depends on the boundary between the two layers being
drawn correctly. That boundary is Open, O5.

Open O5 (the layer boundary). No rule is given for which
transactions count as "the layer that used to charge for
finished programs" and which count as the still taxable
AI, hardware, and energy layer. If the pivot moves the
incumbent's revenue into the taxable layer, B_other grows
and Math result 4 no longer forces an adjustment. The
paper's answer is that the pivot feeds the cycle, Argument
4, but the boundary is not formalized.

Open O6 (employment). L going to L_min is stated in Math
result 3 as part of the conditional, but no employment
equation is given in the paper. How fast L falls with D_r,
and what L_min is, are Open.

## 6. Premise P: the missing premise, stated as Open

Assumption P (political closure, proposed form, NOT yet
stated by Del). The other instruments are politically
unavailable or exhausted: the remaining tax bases cannot
bear the required revenue, spending cuts are not chosen,
and deficits are constrained.

Under Premise P, UBI becomes the residual. Without
Premise P, "UBI will come" is a policy prediction, not a
necessity. The paper half states Premise P in section 7,
"the layer that used to charge for finished programs
thins toward nothing", and section 8, the four brakes.
Formalizing it as a premise is the honest repair. It also
makes the theory testable: if a state funds the transition
by taxing land or compute instead of paying cash, the
"UBI regardless" claim fails while the erosion claim
survives.

This premise is Open. Del still needs to state it as a
premise, in his own words, and confirm or change the form
above. This file does not invent it for him. The wording
above is a proposal for him to confirm, change, or reject.
Until he does, the headline conclusion of the paper is
conditional on an unstated premise, and this file says so.

Argument 9 (why the paper's prose does not already state
Premise P). The paper's section 7 argues that distribution
is the only job the state has left, and section 8 argues
that the brakes delay but do not stop the endpoint. Those
are arguments for Premise P, not Premise P itself. An
argument that the other instruments will fail is not the
same as a stated premise that they are unavailable. The
difference matters for testing: a premise can be checked
against what states actually do, and a state that taxes
land or compute instead of paying cash would falsify the
"UBI regardless" claim under Premise P, while leaving the
erosion claim intact.

Open O7 (Premise P). Del needs to state Premise P, confirm
or change the proposed form above, and say whether it
applies to every state, to most states, or to states above
a stated size. A premise that holds for one state and not
another is not a universal conclusion.

## 7. The delay: logistic adoption and sequential brakes

Definition 8 (logistic adoption). Adoption is logistic:

a(t) = 1 / (1 + e to the power -r (t - t0)).

Here r is the adoption rate and t0 is the midpoint, where
a(t0) = 0.5.

Math result 6 (time to 90 percent). Time from midpoint to
90 percent adoption is:

t90 - t0 = ln(9) / r.

Proof. Set a(t) = 0.9. Then 1 / (1 + e to the power
-r (t - t0)) = 0.9, so e to the power -r (t - t0) = 1/9,
so -r (t - t0) = -ln(9), so t - t0 = ln(9) / r. End of
proof. Checked live: pycodemath math_verify
"verify 1/(1+exp(-log(9))) == 9/10" is VERIFIED symbolic.
SymKit evalf of the same expression is 0.9.

Worked values, checked live with science math_eval and
SymKit evalf, gateway 127.0.0.1:8931/mcp, 2026-12-02:
- If the binding rate is generational, r = 1/75 per year,
  then t90 - t0 = ln(9) * 75 = 164.79184330021647 years,
  about 165 years. Science math_eval "log(9)*75" gives
  164.79184330021647. SymKit evalf "log(9)*75" agrees.
  A pycodemath numeric check of the rounded decimal
  164.79184330021647 returned REFUTED on sampling, because
  the two sides differ in the 14th decimal place by float
  rounding; that is a rounding artifact, not a real
  refutation, and the symbolic identity above is the check
  that matters.
- Time from midpoint to 95 percent: ln(19) * 75 =
  220.83292343748303 years, science math_eval
  "log(19)*75". Time to 99 percent: ln(99) * 75 =
  344.6339887600942 years, science math_eval "log(99)*75".
- Adoption values on the clock that starts at the
  midpoint: a(t0) = 0.5, science math_eval
  "1/(1+exp(0))" = 0.5. After 75 years, a = 0.7310585786300049.
  After 150 years, a = 0.8807970779778823. After 165 years,
  a = 0.9002495108803148, just above 0.9, because 165 is
  just past 164.79. After 200 years, a = 0.935030830871336.
  All science math_eval, 2026-12-02.

A correction to the diagram note, stated plainly. The
prior diagrams note said the UBI curve starts at 0, not
150 years, with 90 percent at 165 years. The plot in this
file starts its horizontal axis at 0, the midpoint t0,
and reaches 90 percent at 164.8 years after t0. But the
curve itself does not start at 0 adoption: a(t0) = 0.5.
A logistic curve never starts at zero adoption. It
approaches 0 only as t goes to minus infinity. If the
clock is meant to start when adoption is near zero, the
paper needs a different starting point: 10 percent
adoption is ln(9)/r = 164.79 years before the midpoint,
so 10 percent to 90 percent takes 2 ln(9)/r = about
329.6 years at r = 1/75. That span is arithmetic from
Math result 6, not a separate measurement. Del needs to
confirm which clock he means: years after the midpoint,
or years after adoption first passes 10 percent. That is
draft choice 2, section 12.

Math result 7 (the delay is a sum, not a max). The paper's
four brakes act in sequence, each one handing the delay to
the next, so the total delay is closer to a sum than to a
max:

T_delay about = T_control + T_incumbent + T_fluency.

The paper's shape is: the control road is tried first, and
a control regime has to be walked to its end before its
failure is conceded; incumbent resistance runs while
control is being tried, and it lasts exactly as long as the
revenue does, and the revenue declines gradually rather
than vanishing, so the fourth brake feeds the second; only
when control has been exhausted and the incumbents have
thinned does the binding constraint become the population's
fluency, and that brake runs on the slowest clock of all,
the replacement of generations. The printing press arrived
in the fifteenth century. Mass literacy did not arrive until
the nineteenth and twentieth. A capability sat available,
and in principle affordable, for roughly four hundred years
while the society able to use it assembled itself one
cohort at a time.

Worked illustration, not a measurement: if T_control = 75
years, T_incumbent = 50 years, and T_fluency = 75 years,
then T_delay = 200 years. Science math_eval "75+50+75" =
200. The three numbers are illustrations chosen to show
the shape, not measurements. No brake time is measured in
the paper.

Argument 10 (the four brakes). The first brake is aim: the
money is private, and private money is aimed by
competition at winning the AI race, because that is what
its owners are rewarded for and what they believe in. The
decision to distribute is public, and public decision
makers do not control the private money. The second brake
is resistance: the companies being bled do not volunteer.
They pivot, they lobby, they litigate, they fund the
argument that the free clones are theft and the builders
are pirates. States, offered the fork, take the control
road first and spend decades discovering its limits one
court case and one leaked model at a time. The third brake
is the condition itself: fluency spreads cohort by cohort.
The fourth brake is the shape of the bleed: it arrives a
little at a time, value first and revenue later, with no
cliff and no single quarter when the old world visibly
ends, and therefore no crisis with a date on it that forces
a legislature to act this session rather than next decade.
Gradual losses are always somebody else's future problem.
These are arguments, not Math results. No brake time is
measured.

Assumption 5 (why gradualness delays action, stated as an
assumption, not a proof, E15). Assume a decision rule in
which the cost of acting now is spread over T years and the
cost of not acting is paid in full. Then, for large T,
action is deferred. No costs or decision rule are defined
here, so this is an assumption, not a proof. This is the
paper's fourth brake, stated as a political economy claim,
not a derivation. The demotion to Assumption 5 was applied
locally 2026-12-01 in ~/workspace/formulizations/10_ubi.md
line 94, not pushed to GitHub. This file keeps that
demotion. The old inequality, "cost of acting now over T
is less than cost of not acting implies defer", proves
nothing as stated, because no costs or decision rule are
defined. It is a restatement of the brake in symbols, not
a derivation. That is error E15, and it is fixed here by
demoting the claim, not by pretending the inequality
proves it.

Argument 11 (a proposed discounted cost form, for Del to
confirm or drop). Define C_act as the one off cost of
acting now, C_wait(t) as the cost per period of waiting,
with discount factor delta in (0, 1). Then defer if:

C_act > sum over t of delta to the power t times C_wait(t).

Without those definitions, the brake is a restatement, not
a derivation. Worked illustration, checked live: if
C_wait = 10 per period and delta = 0.95, the infinite sum
is 10 / (1 - 0.95) = 200, science math_eval
"10/(1-0.95)" = 199.99999999999983. Then C_act = 300
defers, because 300 > 200, and C_act = 100 acts now,
because 100 < 200. The numbers are illustrations, not
measurements. This form is a proposal from the formulas
draft section 10, for Del to confirm, change, or drop.
It is not in the paper.

Open O8 (the rate r). The generational rate r = 1/75 per
year is an assumption, not a measurement. The paper says
"a few hundred years". The formalization supports the
order of magnitude, not a point estimate. If r is twice as
fast, t90 is about 82 years. If r is half as fast, t90 is
about 330 years. Those are arithmetic from Math result 6,
not separate measurements.

Open O9 (sequential brakes). The sum form in Math result 7
assumes the brakes act in sequence with no overlap. If
they overlap, the total is less than the sum. No overlap
rule is given.

## 8. What the paper does not claim: kappa is not here

A check Del asked for in prior work, answered here. The
Statement Design kappa threshold 1/20017 does not appear
in the UBI paper. The full text of the UBI paper PDF was
searched for "kappa" and for "20017": neither appears.
That threshold belongs to a different paper, Statement
Design Arbitrage, formulas draft section 15, where it was
layout uncertain in the PDF extraction. It is not imported
into this formalization, and it cannot be verified from
the UBI paper. Do not quote 1/20017 as a UBI result.
If Del wants that threshold checked, it needs its own
check against the Statement Design paper PDF glyphs, not
against this paper.

## 9. Predictions and falsification

Prediction dates are counted from the paper date,
2026-12-01, unless the paper says otherwise.

| Prediction | Formal statement | Falsifier |
|---|---|---|
| P1 clones reach adoption | There exists a clone with sustained active users and paid professional use, starting in creative software, within 5 years, by late 2031 | In 5 years, clones remain curiosities with no durable user bases while AI capability has continued to advance |
| P2 bleed reaches revenue | dR/dt < 0 over a decade, tracking building fluency, not the business cycle; per seat pricing retreats | Revenue compounds at healthy rates through a period in which building with AI has plainly become a mass skill |
| P3 control before distribution | No state adopts AI linked UBI before a serious control attempt | A major state adopts UBI as an explicit response to AI with no serious control attempt |
| P4 delay dominates | No national AI linked UBI within 25 years, by late 2051 | It arrives within a generation |
| Master falsification | If building is universal and cheap in 20 years, by late 2046, and incumbents still thrive at the same prices, the theory is dead at the root | - |

Math result 8 (P2 is unproven, not confirmed). The paper
is explicit that Adobe's revenue is still growing, so P2
is unproven, not confirmed. The formalization agrees: the
derivative dD_r/dt is negative in the model, but the data
have not yet separated the AI effect from the business
cycle. Open O2.

Argument 12 (P3 is partly observed). Control attempts are
already partly observed in weaker forms, Reported result 5,
section 4. That does not confirm P3, because P3 is about
ordering: control before distribution. The ordering has
not yet been tested, because no state has adopted AI
linked UBI.

Open O10 (P1 measurement). "Meaningful use" needs a
stated threshold: a number of active users, a number of
sustained contributors, a number of professionals doing
paid work. No threshold is given in the paper.

Open O11 (P4 and the master falsifier overlap). P4 says no
national AI linked UBI within 25 years. The master
falsifier says if building is universal and cheap in 20
years and incumbents still thrive, the theory is dead.
Those are different claims with different clocks, and they
should be tested separately.

## 10. What was checked live

Gateway 127.0.0.1:8931/mcp, 14 backends, 168 tools,
2026-12-02, gateway was up, no restart needed.

- Science math_eval "log(9)*75" = 164.79184330021647.
  SymKit evalf "log(9)*75" agrees. That is t90 - t0 at
  r = 1/75.
- Science math_eval "log(9)/(1/75)" = 164.79184330021647,
  same result by the division form.
- Pycodemath math_verify "verify 1/(1+exp(-log(9))) ==
  9/10" = VERIFIED symbolic. SymKit evalf of the same
  expression = 0.9.
- Science math_eval "1/(1+exp(-log(9)))" = 0.9, and
  "1/(1+exp(0))" = 0.5, and "1/(1+exp(-2.1972245773362196))"
  = 0.9. Those are the logistic values at 90 percent, at
  the midpoint, and at t90.
- Science math_eval "1/(1+exp(-(75/75)))" =
  0.7310585786300049, "1/(1+exp(-(150/75)))"
  = 0.8807970779778823, "1/(1+exp(-(165/75)))"
  = 0.9002495108803148, "1/(1+exp(-(200/75)))"
  = 0.935030830871336. Adoption after 75, 150, 165, and
  200 years on the midpoint clock.
- Science math_eval "log(19)*75" = 220.83292343748303,
  time to 95 percent. Science math_eval "log(99)*75" =
  344.6339887600942, time to 99 percent.
- Science math_eval "(1-0.9*0.8)" = 0.28, residual
  demand share at a = 0.9, s(q) = 0.8. Science math_eval
  "100*0.28" = 28, residual demand with D(p) = 100.
- Science math_eval "0.13*6.76" = 0.8788, and
  "6.76*1.13" = 7.6388, arithmetic on the reported Adobe
  revenue figure.
- Science math_eval "10/(1-0.95)" = 200, the discounted
  waiting cost sum in Argument 11.
- Science math_eval "75+50+75" = 200, the illustrative
  sequential delay sum in Math result 7.
- Science calc_differentiate on R = 100 p (1 - a s) with
  respect to a gives -100 p s, the demand part falling
  with adoption.
- SymKit diff of 1/(1+exp(-r(t-t0))) with respect to t
  gives r exp(-r(t-t0)) / (exp(-r(t-t0)) + 1) squared,
  the logistic derivative, positive, so adoption rises
  with time.
- No tool disagreed with any other tool on any number.
  The one pycodemath numeric check that returned REFUTED
  was a float rounding artifact in the 14th decimal place,
  noted in section 7, and the symbolic check of the same
  identity is VERIFIED.

## 11. Open items

O1. The novice in the paper's scenario is still a
scenario, not a documented case. Section 1.
O2. No method is given to separate the revenue bleed
from the business cycle. Section 2.
O3. No threshold is given for "building is a mass
skill". Section 3.
O4. No measurement of leakage rates, mirror counts, or
home hardware capability for the control road. Section 4.
O5. No rule for the boundary between the layer that
thins and the still taxable AI, hardware, and energy
layer. Section 5.
O6. No employment equation: how fast L falls with D_r,
and what L_min is. Section 5.
O7. Premise P is unstated. Del needs to state it, confirm
or change the proposed form, and say which states it
applies to. Section 6.
O8. The generational rate r = 1/75 per year is an
assumption, not a measurement. Section 7.
O9. The sequential brakes sum assumes no overlap. No
overlap rule is given. Section 7.
O10. P1 needs a stated threshold for meaningful use.
Section 9.
O11. P4 and the master falsifier have different clocks
and should be tested separately. Section 9.
O12. Lean is a to do only. No Lean proof is claimed.
The logistic identities and the budget identity are
candidates for a small real proof once Mathlib is
installed; Mathlib is not installed, and nothing is
claimed here.

## 12. Draft choices Del needs to confirm or change

1. The headline
conclusion is conditional on Premise P, which is Open.
Confirm or change the proposed form of Premise P in
section 6, and say which states it applies to.
2. The delay clock: years after the midpoint t0, where
a(t0) = 0.5, or years after adoption first passes 10
percent, which is 164.79 years before the midpoint.
The diagram in this file uses the midpoint clock, with
its horizontal axis starting at 0, and reaches 90
percent at 164.8 years after t0.
3. The proposed discounted cost form for Assumption 5,
Argument 11: confirm, change, or drop it. Without it,
Assumption 5 stays an assumption, not a derivation.
4. The illustrative brake times in Math result 7, 75
plus 50 plus 75 years: confirm as illustrations, or
replace them with measured or argued times.
5. The illustrative tax base numbers in the diagram,
panel 3: confirm as illustrations, or replace them.
6. The shared symbol table across all seven
formalizations: proposed, not yet agreed. In this file,
population is Pop to avoid clashing with Premise P,
and F, G, r, and tau are local to this file, with
their clashes noted in the Symbols table.
7. Worked numbers, uniform adoption examples, the
Adobe arithmetic, and the discount example are
illustrations and Reported results, not measurements.

## 13. What this file does not do

It does not push to GitHub. It does not deposit to
Zenodo. It does not start Theory 7, Connected Universes.
It does not import the Statement Design kappa threshold
1/20017 into UBI; section 8 explains why. It does not
claim UBI follows from the arithmetic alone. It does not
claim the novice has been found, the bleed has reached
revenue, or the delay has been measured. Those are the
paper's predictions, and they are listed as predictions
in section 9, with their falsifiers.

Diagram: formal-01-ubi.png, three panels: logistic
adoption with 90 percent at 164.8 years after the
midpoint, residual demand falling as adoption rises, and
the tax base in the layer with all three terms shrinking.
Checked visually, legible, no overlap. The panel 1
annotation states plainly that a(t0) = 0.5, not 0.
