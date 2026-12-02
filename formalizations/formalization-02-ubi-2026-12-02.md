# Formalization 02: UBI Will Come Eventually (Theory 6 of 7, canon draft v2)

DRAFT ONLY. NOT FOR DEPOSIT. NOT VERIFIED AS ORIGINAL. CANON DRAFT v2
for this theory.
Del must read this himself before any deposit or publication.
This is the second formalization draft for this theory. Formalization 01
is untouched.

Numbering scheme used in this file, and proposed for all seven
files: the number in the title is the draft version. 02 means
second draft. The theory number is given separately, 6 of 7.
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
section 10, the formulas draft section 10
(formulas-all-theories-draft-2026-12-01.md), and Formalization 01
for this theory. Two reviews of Formalization 01, pasted by Del
2026-12-02, are applied here, overlaps counted once. The reviews
are referred to below as Claude and ChatGPT.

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
calculator checks, and prior formalizations dropped Lean from
the public version when that was all it was. Lean is listed as
a to do in section 11 instead.

Assumptions in this file are numbered 1 to 4, in order of first
use. Formalization 01 called the gradualness claim "Assumption 5"
because it inherited the number from the repo file, where it was
the fifth assumption in that file. That numbering had no 1 to 4
in this file, so it is renumbered here as Assumption 4, with this
note as the explanation. Premise P is not a single assumption
here: it is Assumptions 1, 2, and 3 taken together, section 6.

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
must adjust when the tax base in the layer thins, and only if
the gap is real. It does not prove that the adjustment is UBI.
UBI follows only if the other instruments are closed off, the
state has chosen to preserve a minimum level of purchasing
power for every person, and the cash is paid from a base that
can still bear it. That closure is a political premise,
Premise P, and Del still needs to state it as a premise. It is
Open in this file, section 6.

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
| F | Fixed cost of the incumbent per period | Cost |
| D(p) | Demand for the original at price p | Demand |
| Pi | Profit of the incumbent in the layer, Pi = (p - c) D_r - F | Money |
| K | Total upfront cost of building a clone, including labour time | Cost |
| C_switch | A customer's cost of switching to the clone | Cost |
| H | Comparison horizon, number of periods | Count |
| q | Clone quality relative to the original, in [0, 1] | Quality |
| s(q) | Share of use cases for which the clone is good enough, in [0, 1], increasing in q | Share |
| a(t) | Adoption of clones at time t, in [0, 1] | Share |
| K_cap | Adoption plateau, in (0, 1], the highest share that ever adopts | Share |
| D_r(p, t) | Residual demand for the original: what is left after clones take their share | Demand |
| R | Incumbent revenue in the layer, R = p D_r | Money |
| g_R(t) | Revenue growth rate, (1/R) dR/dt | Rate |
| W | Wage bill in the layer | Money |
| L_old | Employment in the old commercial product layer | Count of jobs |
| L_support | Residual maintenance and support employment | Count of jobs |
| w_bar | Average wage in the layer | Money |
| tau_c, tau_w, tau_s | Tax rates on profit, wages, and sales | Rate |
| B_layer | Tax revenue from this layer | Money |
| B_AI | Tax revenue from the AI, hardware, and energy layer | Money |
| B_other | Tax revenue from all other bases: land, consumption, capital | Money |
| B_total | Total tax revenue, B_layer + B_AI + B_other | Money |
| sigma | Layer share of total revenue, B_layer / B_total | Share |
| G | Other government spending | Money |
| U | UBI per person | Money |
| Pop | Population | Count of people |
| Def | Deficit financing in the period | Money |
| Gap | Financing gap, G + U Pop - B_other - B_AI | Money |
| r | Logistic adoption rate, per year | Rate |
| t0 | Logistic midpoint: the time when a(t0) = K_cap / 2 | Time |
| t90 | Time when adoption reaches 90 percent of its plateau | Time |
| Premise P | Political closure: Assumptions 1, 2, and 3 together | Premise |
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
measure as in Theories 2 and 5. D here is demand, not defence
as in Theory 3. s here is a good enough share, not a state
variable. delta here is a discount factor, not a loop coupling
as in Theory 3. a(t) here is adoption, not the cosmological
scale factor as in Theory 5. K here is a clone building cost,
and K_cap is a separate symbol for the adoption plateau, so
the two do not collide. A shared symbol table across all seven
formalizations is proposed as a draft choice, section 12, not
yet agreed.

## 1. The engine: a clone that is good enough

Definition 1 (engine condition, corrected). The engine fires
for a given customer when the total cost of switching, counted
over the same horizon as the price it replaces, is less than
the price of staying, and the clone is good enough for that
customer's use case:

K + C_switch + upkeep < sum over j = 1 to H of p_j.

For constant monthly price p, this is:

K + C_switch + upkeep < H p.

Plain words: building a clone is a one off cost, while the
subscription is paid every period. Comparing the two directly
is a category error. Formalization 01 compared k + c_switch
with p, which is wrong as written: a 500 dollar clone against
a 30 dollar monthly price looks like a bad deal at 500 < 30,
but the original costs 360 dollars every year, so the clone
pays for itself in about 17 months. The corrected condition
compares totals over the same horizon H. The paper's scenario
has K about 0, one subscription already owned, but that does
not make the clone free: the person's time, additional usage
costs, maintenance, and future compatibility still count, and
they sit in K and upkeep here. Upkeep is a draft addition,
not in the paper; Del can drop it, but the horizon cannot be
dropped, because without it the inequality compares unlike
quantities.

Worked example, checked live. K = 500, C_switch = 0,
upkeep = 0, p = 30 per month. Then H must satisfy
500 < 30 H, so H > 16.67 months. At H = 24 months the
saving is 720 - 500 = 220. The numbers are illustrations,
not measurements.

Definition 2 (residual demand). Let D(p) be demand for the
original at price p. With adoption a(t) and good enough share
s(q), residual demand is:

D_r(p, t) = (1 - a(t) s(q)) D(p).

a(t) here is the share of the relevant market's demand that
has adopted clones, not simply the percentage of the general
population using AI. Adoption and clone quality are treated
as independent factors that multiply together in this first
model. That is a simplification: real adoption also depends
on switching costs, data compatibility, reliability, network
effects, customer support, and the particular work being
performed.

Math result 1 (demand erosion at fixed price). If a free
clone with s(q) > 0 is available, residual demand is strictly
decreasing in adoption at fixed p, and at a = 1,
D_r = (1 - s(q)) D(p). If s(q) = 1, residual demand is zero
at any positive price.

Proof. Immediate from Definition 2: D_r falls as a rises,
because the factor (1 - a s(q)) falls, provided D(p) > 0
and s(q) > 0. At a = 1 the factor is (1 - s(q)). If
s(q) = 1 the factor is 0. End of proof.

This result was called "price collapse" in Formalization 01.
That name is wrong: it shows demand erosion at a fixed price,
not a price collapse. The incumbent can answer by cutting
price, and a(t) in this model does not depend on p at all,
so the model says nothing about that answer. A price
response needs its own equation, Open O2.

Worked example, checked live, carried from v1. Take a = 0.9
and s(q) = 0.8. Then 1 - a s(q) = 1 - 0.72 = 0.28. Residual
demand is 28 percent of D(p). Science math_eval:
(1 - 0.9 * 0.8) = 0.28. With D(p) = 100 units, D_r = 28
units. At a = 1 and s(q) = 0.8, D_r = 0.2 D(p). So 20
percent of demand and revenue remain at full adoption when
s(q) = 0.8. The erosion limit needs s(q) to go to 1, and
the paper itself says deep workflow professionals stay
longest, section 5.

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
needs, is a prediction, Prediction P1, section 8. The paper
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
rechecked here. Naming note: the paper calls the project
PhotoCraft in section 3 and "the ArtCraft case" in section 5,
and the Barchart reference calls it ArtCraft. The name is
unresolved in the paper itself. See the changelog, section 9.

Open O1 (the novice). The paper's central scenario, an
eighteen year old novice building a working Photoshop clone
alone in twelve hours, is still a scenario. Nothing in this
file claims he has already been found.

## 2. The bleed: revenue falls, expectations fall first

Definition 3 (revenue). Revenue in the layer is:

R = p D_r.

Written out with the adoption and price in it:

R(t) = p(t) [1 - a(t) s(q)] D(p(t)).

Math result 2 (revenue log derivative). If R > 0, then:

dR / R = dp / p + dD_r / D_r.

Proof. R is a product, p times D_r. The log derivative of a
product is the sum of the log derivatives. End of proof.
Checked live: science calc_differentiate on R = 100 p (1 - a s)
with respect to a gives -100 p s, the demand part falling
with adoption.

Definition 4 (revenue growth rate). The revenue growth rate is:

g_R(t) = (1 / R(t)) dR / dt.

Prediction P2 in section 8 is stated in terms of g_R, not in
terms of dR/dt alone: g_R(t) goes to 0, then g_R(t) < 0.
Formalization 01 wrote dR/dt < 0 and called it revenue
growth decelerating toward zero before turning negative.
Those are related but not the same measurement. The
derivative of revenue measures whether total revenue is
increasing or decreasing. The growth rate measures the rate
at which revenue changes relative to its level. The paper
distinguishes the present situation, where Adobe revenue is
still growing, from the future decline it predicts, and the
growth rate form preserves that distinction.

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

Reported result 2 (Adobe, the named example, arithmetic
corrected). As of late 2026, Adobe's revenue is still growing
at double digit rates, roughly 13 percent in its fiscal third
quarter, to 6.76 billion dollars. Its stock is down roughly
30 percent in 2026 and more than half from its 2021 peak, its
valuation multiple has compressed, and a procession of major
banks has downgraded it, citing AI threats to its pricing
power and its per seat model, with one downgrade naming the
free clones directly. The bleed, so far, is in expectations
and in growth rates. The theory predicts it reaches revenue
as adoption completes. That prediction is stated as a
prediction, Prediction P2, section 8, and the paper says
plainly that on current evidence P2 is unproven, not
confirmed. These are the paper's numbers, not independently
rechecked here.

Arithmetic on them, corrected from Formalization 01 and
checked live. 13 percent is year over year growth to 6.76
billion, so the prior year quarter was 6.76 / 1.13 =
5.98230088495575 billion, about 5.98 billion, and the
increase is 6.76 - 5.98 = 0.7776991150442472 billion, about
0.78 billion, not 0.8788 billion. Formalization 01 computed
0.13 times 6.76 = 0.8788, which is 13 percent of the current
quarter, not the increase over the prior year quarter. That
was wrong and is fixed here. Science math_eval "6.76/1.13"
= 5.982300884955753, "6.76-6.76/1.13" = 0.7776991150442472.
SymKit evalf "6.76/1.13" = 5.98230088495575, agreeing.
The v1 claim that "next quarter revenue would be 6.76 times
1.13 = 7.6388 billion" is dropped: at the same 13 percent
growth, 7.6388 billion is the same quarter next year, not
next quarter. That is arithmetic on the reported figure,
not a forecast.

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

Open O2 (separating the bleed from the business cycle, and
the price response). Prediction P2 requires revenue growth
to decelerate tracking the spread of building fluency, not
the business cycle. No method for that separation is given
in the paper. It is Open. Separately, a(t) does not depend
on p in this model, so the incumbent's price response is
not modelled. It is Open.

## 3. The condition: the shift must keep spreading

Definition 5 (the condition). The theory is conditional on
a shift still underway: more people moving toward AI,
learning to use it to build, learning GitHub, learning to
reverse engineer the products they used to rent. If that
shift stalls, the theory stalls with it.

Definition 6 (two adoption clocks). The paper uses one
adoption curve for two different things: adoption inside
creative software, which can move fast, and adoption across
the general population, which moves a generation at a time.
This file separates them:

a_software(t): share of the creative software market's
demand that has adopted clones. This can move in years.

a_population(t): share of the general population able to
build with AI. This moves on a generational clock.

Prediction P2, which expects creative software revenue
growth to turn negative over the coming decade, runs on
a_software. The delay in section 7, a few hundred years,
runs on a_population. Formalization 01 used one rate
r = 1/75 per year for both, which makes the two timescales
look contradictory. They are not contradictory once the
clocks are separated, but the separation has to be stated,
and each rate needs its own measurement. Neither rate is
measured in the paper.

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

Definition 7 (the fork). The state faces two roads. Road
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
and Prediction P3, section 8, stakes the fork's ordering
on it.

## 5. The tax base and the budget: what the arithmetic does prove

Definition 8 (profit and exit). Profit in the layer is:

Pi = (p - c) D_r - F,

where c is marginal cost per unit and F is fixed operating
cost per period. The firm exits, or stops paying profit tax
in the layer, when profit falls to zero or below, which is
when:

D_r < F / (p - c).

Worked example, checked live. Suppose F is half the firm's
full demand margin, so F = 0.5 (p - c) D(p). Then exit comes
when D_r < 0.5 D(p), which is when 1 - a s(q) < 0.5, which
is when a s(q) > 0.5. At s(q) = 0.8, that is a > 0.5 / 0.8
= 0.625. Science math_eval "0.5/0.8" = 0.625. So the firm
can exit long before adoption completes and long before
s(q) reaches 1. The exit threshold is a real mechanism in
the model, and it is sharper than the limit argument below:
the layer can empty by exit, not only by gradual erosion.
The numbers are illustrations, not measurements.

Definition 9 (tax base in the layer, corrected, E14).
Government revenue from the layer is:

B_layer = tau_c max(Pi, 0) + tau_w W + tau_s p D_r,

where Pi is profit, W the wage bill, tau_c, tau_w, tau_s
the tax rates. The layer also provides employment.

The max matters. The as written file used tau_c Pi, which
would be negative on losses, and that is wrong: a firm with
negative profit pays no profit tax on the loss. It may also
exit, or carry losses forward. The corrected file uses
tau_c max(Pi, 0). This fix was already in
FORMULAS_CORRECTED_2026-12-01.md section 10, and this file
uses the corrected form.

Definition 10 (employment). The wage bill is:

W(t) = w_bar(t) L_old(t),

where w_bar is the average wage and L_old is employment in
the old commercial product layer. Residual maintenance and
support employment is a separate quantity, L_support, which
goes to L_min, the residual service and support layer. This
distinction matters: Formalization 01 said employment L
goes to L_min while its wage bill W goes to zero, which
risks saying employment remains positive while its entire
wage bill becomes zero. Here L_old can fall to zero while
L_support remains at L_min with its own small wage bill.
How fast L_old falls with D_r, and what L_min is, are Open,
O6.

Math result 3 (conditional erosion, circularity removed).
If a goes to 1 and s(q) goes to 1, and taxable profit,
wages, and taxable sales in the layer all shrink toward
zero, then B_layer goes to 0 in the layer.

Proof. Each term in Definition 9 is tau times a base. If
max(Pi, 0) goes to 0, W goes to 0, and p D_r goes to 0,
then each term goes to 0, so their sum goes to 0. End of
proof.

The condition is the whole point, and it is stated more
honestly here than in Formalization 01. That file proved
the same limit, but its proof was circular in the form
stated: the terms are all nonnegative, so "the sum goes
to 0" is the same as the assumption that each term does.
Nothing in Definitions 2 and 9 proves that profit and
wages shrink with D_r. "Each term is proportional to D_r"
is not established by the definitions, and this file does
not claim it. Profit and wages could in principle survive
by other routes: the firm could pivot inside the layer,
sell services, or keep a premium tier. The limit argument
needs explicit behaviour for wages and profit, and exit
rules, and the exit rule is now Definition 8, but the wage
behaviour is still an assumption. So Math result 3 is
conditional on all three terms shrinking at once. The
antecedent is an assumption about all three terms, not a
consequence of adoption alone. Pax section 10 makes the
same point. The result also assumes tax rates remain fixed
or bounded: if tax rates rise dramatically as tax bases
shrink, tax revenue need not approach zero. That
assumption is stated here, not hidden.

Definition 11 (adoption plateau). Adoption does not have
to reach 1. Let K_cap be the plateau, in (0, 1], the
highest share that ever adopts:

a(t) = K_cap / (1 + e to the power -r (t - t0)).

Then erosion is capped at K_cap times s(q), and residual
demand has a floor:

D_r / D(p) >= 1 - K_cap s(q).

Worked example, checked live. K_cap = 0.8 and s(q) = 0.8
give a maximum erosion of 0.64, so the residual floor is
1 - 0.8 times 0.8 = 0.36. Science math_eval "1-0.8*0.8"
= 0.3599999999999999, about 0.36. So 36 percent of demand
remains forever under those numbers, and B_layer does not
go to zero. The erosion limit in Math result 3 needs
K_cap = 1 and s(q) = 1, and the paper's own example uses
s(q) = 0.8 with deep workflow professionals staying
longest. The plateau is a draft addition, not in the paper.
Del can confirm, change, or drop it, but without it the
model silently assumes every customer eventually adopts.

Definition 12 (state budget, corrected). The state must
satisfy:

G + U Pop <= B_layer + B_AI + B_other + Def,

where G is other spending, U the UBI per person, Pop the
population, B_AI tax revenue from the AI, hardware, and
energy layer, B_other tax revenue from all other bases
(land, consumption, capital), and Def deficit financing in
the period. Debt sustainability is a separate condition,
not in this equation: borrowing can cover a gap for a
period, and whether it can do so indefinitely is a
different question, Open O7.

Definition 13 (financing gap and layer share). The
financing gap, after the layer is gone, is:

Gap = G + U Pop - B_AI - B_other.

Gap > 0 means the remaining tax bases cannot cover the
chosen expenditure commitments. The layer share is:

sigma = B_layer / B_total,

where B_total = B_layer + B_AI + B_other. "Something must
adjust" holds only if the budget was binding and the lost
layer is a meaningful share of revenue. If sigma is 2
percent, the adjustment is 2 percent, and it can be a
small tax rise or a small cut, not a transformation.

Math result 4 (the arithmetic conclusion, corrected).
If B_layer goes to 0, and Gap > 0, and the state maintains
its expenditure commitments G and U Pop, then the state
must obtain additional revenue, reduce spending, borrow,
or change its financial arrangements.

Proof. The budget identity in Definition 12 has a fixed
left side if G, U, and Pop are held, and a shrinking right
side once B_layer is gone and Def is held. Some term must
change to restore the inequality, and Gap > 0 is exactly
the statement that the remaining bases do not cover the
left side. End of proof.

Worked counterexample, from the ChatGPT review, which
Formalization 01 missed. Before erosion: G = 100 billion,
layer tax revenue 40 billion, other tax revenue 200
billion, total revenue 240 billion. After the layer
disappears: G = 100 billion, layer revenue 0, other
revenue 200 billion, total revenue 200 billion. No budget
adjustment is required: the remaining revenue still covers
spending. Gap = 100 - 200 = -100, which is not greater
than 0, so Math result 4 does not apply. Formalization 01
concluded "something must adjust" from B_layer going to 0
alone, without the Gap > 0 condition. That was wrong and
is fixed here. The numbers are illustrations, not
measurements.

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
change, and only when Gap > 0. To get UBI, the theory needs
an additional premise, Premise P, section 6. This result
is kept from Formalization 01 unchanged: both reviews
called it the best part of the file.

Argument 8 (the budget runs the wrong way, and the funding
clause). UBI is spending, so it sits on the left side of
the budget identity, G + U Pop. A thinning tax base argues
against paying UBI, not for it: the state has less money,
not more. UBI answers an income problem, not a revenue
problem. The income problem is that households no longer
receive paychecks from company production in the layer.
The revenue problem is that the state no longer collects
tax from that production. The two problems point in
opposite directions for the budget: the first says the
state should pay people, the second says it cannot afford
to. So the theory needs a funding clause: UBI is paid from
a base that can still bear it, namely the still taxable AI,
compute, and energy layer, B_AI. That is the layer the
paper says it "claims nothing about", yet it is the funding
source the conclusion needs. Altman 2021, cited in the
paper's references, proposes exactly this: taxing the
capital and compute layer to fund distribution. This file
does not adopt Altman's proposal as the paper's claim. It
states the funding clause as Assumption 3, section 6, for
Del to confirm, change, or drop.

Argument 9 (the layer boundary). People in that world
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
depends on the boundary between the layers being drawn
correctly. The boundary is Open, O5. To make the movement
visible, split the total:

B_total = B_legacy + B_AI + B_other,

where B_legacy is the old commercial software layer
(B_layer above), B_AI is the AI, hardware, and energy
layer, and B_other is everything else. If the pivot moves
the incumbent's revenue into the taxable AI layer, B_AI
grows and Math result 4 no longer forces an adjustment.
The paper's answer is that the pivot feeds the cycle,
Argument 4, but the boundary is not formalized. There is
also a distinction between people building things for their
own use, which generates no ordinary sales revenue, and
people selling things they build, which can generate taxable
income even when no traditional software company is involved.
The argument is stronger as a weakening of company based
tax collection than as a claim that individual production is
inherently impossible to tax.

Open O5 (the layer boundary). No rule is given for which
transactions count as "the layer that used to charge for
finished programs" and which count as the still taxable
AI, hardware, and energy layer. Section 5.

Open O6 (employment). L_old going to zero and L_support
going to L_min are stated in Definitions 8 and 10, but no
employment equation is given in the paper. How fast L_old
falls with D_r, and what L_min is, are Open.

Open O7 (deficits and debt). Def covers a gap for a period.
Whether borrowing can cover it indefinitely, and at what
cost, is a separate debt sustainability condition, not
stated here. It is Open.

## 6. Premise P: the missing premise, stated as Open

Premise P is the closure that turns the arithmetic into the
headline conclusion. Formalization 01 proposed one
condition: the other instruments are politically unavailable
or exhausted. That is not enough, and both reviews show why.
Under that proposed form, the remaining bases cannot bear
the required revenue, so they cannot bear G + U Pop either,
and P excludes UBI instead of making it "the residual".
Premise P needs three conditions, and all three are
assumptions, not theorems. Del still needs to state them in
his own words.

Assumption 1 (distribution objective). The state has chosen
to preserve a minimum level of material purchasing power for
every person, rather than merely maintaining government
operations. Without this, the state could let household
income fall and keep only its own operations funded, and no
distribution follows.

Assumption 2 (instrument closure). Universal, unconditional
cash transfers are the remaining politically and economically
acceptable way to meet that objective. The alternatives are
not UBI, and each of them has to be closed off for the
argument to reach UBI rather than something else:

- targeted income support;
- universal basic services;
- public employment;
- food, housing, or energy distributed directly;
- a negative income tax;
- a public ownership or dividend system.

Any one of these could distribute resources without creating
UBI. Assumption 2 says they are unavailable or exhausted.
That is a political claim, not a mathematical consequence.

Assumption 3 (funding clause). UBI is paid from a base
that can still bear it, namely the still taxable AI,
compute, and energy layer, B_AI, and that layer can bear
U Pop on top of G. Without this, the budget identity
forbids UBI exactly when the layer thins, and Premise P
contradicts itself. With it, the argument has the shape:
tax base erosion, then financing gap, then existing
alternatives unavailable, then universal cash distribution
required, then UBI, funded from B_AI.

Under Assumptions 1, 2, and 3 together, UBI becomes the
residual. Without any one of them, "UBI will come" is a
policy prediction, not a necessity. The paper half states
Premise P in section 7, "the layer that used to charge for
finished programs thins toward nothing", and section 8,
the four brakes. Formalizing it as a premise is the honest
repair. It also makes the theory testable: if a state funds
the transition by taxing land or compute instead of paying
cash, the "UBI regardless" claim fails while the erosion
claim survives.

This premise is Open. Del still needs to state it as a
premise, in his own words, and confirm or change the form
above, and say whether it applies to every state, to most
states, or to states above a stated size. A premise that
holds for one state and not another is not a universal
conclusion. This file does not invent it for him. The
wording above is a proposal for him to confirm, change, or
reject. Until he does, the headline conclusion of the paper
is conditional on an unstated premise, and this file says so.
Do not describe UBI as mathematically inevitable. The paper
can argue it is the most likely political outcome. That is a
different claim from mathematical necessity, and the word
"regardless" in the paper's headline has not been
demonstrated for every possible political and economic
arrangement, only for the arrangements Premise P leaves open.

Argument 10 (why the paper's prose does not already state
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

## 7. The delay: logistic adoption and overlapping brakes

Definition 14 (logistic adoption, with plateau). Adoption is
logistic with plateau K_cap:

a(t) = K_cap / (1 + e to the power -r (t - t0)).

Here r is the adoption rate and t0 is the midpoint, where
a(t0) = K_cap / 2. With K_cap = 1 this is the v1 form.

Math result 6 (time to 90 percent of the plateau). Time from
midpoint to 90 percent of the plateau is:

t90 - t0 = ln(9) / r.

Proof. Set a(t) = 0.9 K_cap. Then 1 / (1 + e to the power
-r (t - t0)) = 0.9, so e to the power -r (t - t0) = 1/9,
so -r (t - t0) = -ln(9), so t - t0 = ln(9) / r. End of
proof. Checked live: pycodemath math_verify
"verify 1/(1+exp(-log(9))) == 9/10" is VERIFIED symbolic.
SymKit evalf of the same expression is 0.9.

This is a time to 90 percent adoption, not a time to UBI.
There is no trigger threshold in the paper that turns
adoption into UBI, and today's adoption is not set, so no
date for UBI follows from this result alone. That is stated
here because Formalization 01 let the two be read as the
same thing. The spans below are arithmetic from Math
result 6, not separate measurements.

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
- Time from 10 percent to 90 percent: 2 ln(9) / r =
  329.58368660043294 years at r = 1/75. Science math_eval
  "2*log(9)*75" = 329.58368660043294. SymKit evalf agrees,
  329.583686600433. Time from 1 percent to 90 percent:
  (ln(9) + ln(99)) * 75 = 509.42583206031065 years.
  Science math_eval "(log(9)+log(99))*75" =
  509.42583206031065. So "165 years" is the time from the
  50 percent midpoint, not from the start of adoption.

A correction to the diagram note, stated plainly, carried
from v1. The prior diagrams note said the UBI curve starts
at 0, not 150 years, with 90 percent at 165 years. The plot
in this file starts its horizontal axis at 0, the midpoint
t0, and reaches 90 percent at 164.8 years after t0. But the
curve itself does not start at 0 adoption: a(t0) = 0.5.
A logistic curve never starts at zero adoption. It
approaches 0 only as t goes to minus infinity. If the
clock is meant to start when adoption is near zero, the
paper needs a different starting point: 10 percent
adoption is ln(9)/r = 164.79 years before the midpoint,
so 10 percent to 90 percent takes 2 ln(9)/r = about
329.6 years at r = 1/75. Del needs to confirm which clock
he means: years after the midpoint, or years after adoption
first passes 10 percent. That is draft choice 2, section 12.

Argument 11 (the delay is timing, not a sum). The paper's
four brakes do not all act in sequence, and the total delay
is determined by their actual dependency structure, not by
adding all brake durations. Formalization 01 said the total
is a sum, T_delay about = T_control + T_incumbent +
T_fluency = 200 years for the illustration. That contradicts
the paper itself. The paper says, on page 10, that
incumbent resistance runs "while control is being tried",
so those two overlap. It also says fluency becomes the
binding constraint only after control has been exhausted
and the incumbents have thinned, so fluency runs after the
other two. The paper's own text therefore gives:

T_delay = max(T_control, T_incumbent) + T_fluency.

For the illustration T_control = 75, T_incumbent = 50,
T_fluency = 75 years, that is max(75, 50) + 75 = 150 years,
not 200. Pycodemath math_eval "max(75, 50) + 75" = 150.
The 150 is not proven in place of the 200: both are
illustrations, neither is an empirical forecast, and
fluency itself spreads while the other processes are
happening, so even 150 could overstate the delay. The
general event formulation is: if all three processes begin
together and progress independently toward completion,
T_endpoint = max(T_C, T_I, T_F). If one cannot start until
another finishes, the formula changes to a sum for those
two. The important correction is that total delay follows
the dependency structure, and the dependency structure has
to be established first. Adding T_fluency to the logistic's
165 years also double counts, since a(t) already runs from
now: the fluency clock and the adoption clock are the same
clock, not two clocks stacked end to end.

Argument 12 (the four brakes, restated). The first brake is
aim: the money is private, and private money is aimed by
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
measured. Note also that the first brake, private capital's
aim, has no separate duration of its own, while the fourth
brake, gradualness, feeds into incumbent resistance. The
three time variables do not independently represent four
measured brakes. The brakes are causal influences, and
their timing is modelled separately, Argument 11.

Assumption 4 (why gradualness delays action, stated as an
assumption, not a proof, E15). Assume a decision rule in
which the cost of acting now is spread over T years and the
cost of not acting is paid in full. Then, for large T,
action is deferred. No costs or decision rule are defined
here, so this is an assumption, not a proof. This is the
paper's fourth brake, stated as a political economy claim,
not a derivation. The demotion to an assumption was applied
locally 2026-12-01 in ~/workspace/formulizations/10_ubi.md
line 94, not pushed to GitHub. This file keeps that
demotion, renumbered from "Assumption 5" to Assumption 4,
see the note at the top of this file. The old inequality,
"cost of acting now over T is less than cost of not acting
implies defer", proves nothing as stated, because no costs
or decision rule are defined. It is a restatement of the
brake in symbols, not a derivation. That is error E15, and
it is fixed here by demoting the claim, not by pretending
the inequality proves it.

Model result 1 (a decision model that gives a finite delay,
proposed, not in the paper). Let PV(tau) be the present
value of acting at time tau:

PV(tau) = sum over t = 0 to tau - 1 of delta to the power t
times C_wait(t), plus delta to the power tau times C_act(tau).

The decision maker compares PV(tau) across action dates
tau, and acts at the tau that minimises it. This replaces
the v1 form, which compared acting now with waiting
indefinitely. That comparison cannot give a finite delay,
and Claude checked this numerically. For constant waiting
cost w, the cost difference between waiting one more period
and acting now is:

V(T + 1) - V(T) = delta to the power T times
(w - (1 - delta) C).

So the sign never changes with T. With delta = 0.95,
C_act = 300, w = 10 per period, the threshold is
(1 - delta) C = 15, and w = 10 is below it, so waiting is
always cheaper and the decision maker never acts. With
C_act = 100, the threshold is 5, and w = 10 is above it, so
acting at once is always cheaper. Checked live: pycodemath
math_eval "0.95**10*(10-(1-0.95)*300)" = -2.99368469619190,
negative, wait; "0.95**10*(10-(1-0.95)*100)" =
2.99368469619189, positive, act now. The v1 illustration,
C_act = 300 defers and C_act = 100 acts now because the
infinite sum 10 / (1 - 0.95) = 200 sits between them, gives
"act now or never", not "later". It does not establish a
delay of hundreds of years.

A finite delay needs a growing waiting cost. Let
w(t) = w0 e to the power g t. Then the decision maker acts
when the waiting cost reaches the threshold, which gives:

T* = ln((1 - delta) C / w0) / g.

Worked example, checked live. delta = 0.95, C = 300,
w0 = 1, g = 0.02 per period. Then (1 - delta) C = 15, and
T* = ln(15) / 0.02 = 135.4025100551105 periods, about 135.
Science math_eval "log(15)/0.02" = 135.4025100551105.
SymKit evalf "log(15)/0.02" = 135.40251005511, agreeing.
Science math_eval "exp(0.02*135.4025)" = 14.999996983467152,
about 15, confirming the threshold is met at T*. A slower
bleed, smaller g, gives a longer delay: this is the fourth
brake formalized. The numbers are illustrations, not
measurements, and the model is a proposal for Del to
confirm, change, or drop. Without it, Assumption 4 stays
an assumption, not a derivation. This model result still
needs a model of benefits, political constraints, changing
costs, and uncertainty before it is a complete decision
model.

Open O8 (the rate r). The generational rate r = 1/75 per
year is an assumption, not a measurement. The paper says
"a few hundred years". The formalization supports the
order of magnitude, not a point estimate. If r is twice as
fast, t90 is about 82 years. If r is half as fast, t90 is
about 330 years. Those are arithmetic from Math result 6,
not separate measurements. The software rate and the
population rate are separate, Definition 6, and neither is
measured.

Open O9 (brake timing). The dependency structure in
Argument 11 is the paper's own text, but no brake time is
measured, and fluency may overlap the other brakes more
than the paper allows. No overlap rule is given beyond the
paper's text.

## 8. Predictions and falsification

Prediction dates are counted from the paper date,
2026-12-01, unless the paper says otherwise.

| Prediction | Formal statement | Falsifier |
|---|---|---|
| P1 clones reach adoption | There exists a clone with sustained active users and paid professional use, starting in creative software, within 5 years, by late 2031. Draft thresholds, for Del to confirm: at least 10,000 sustained active users, at least 100 sustained contributors, at least 100 professionals doing paid work in it | In 5 years, clones remain curiosities with no durable user bases while AI capability has continued to advance |
| P2 bleed reaches revenue | g_R(t) goes to 0, then g_R(t) < 0, over a decade, tracking building fluency, not the business cycle; per seat pricing retreats | Revenue growth stays healthy through a period in which building with AI has plainly become a mass skill |
| P3 control before distribution, per state | For each state S, a serious control attempt in S precedes any AI linked UBI in S. A serious control attempt is defined per state as a licensing law proposed or passed, an export restriction, or an access cutoff, stated in advance | A major state adopts UBI as an explicit response to AI with no serious control attempt in that state |
| P4 delay dominates | No national AI linked UBI within 25 years, by late 2051, where AI linked means the adopting legislation explicitly cites AI driven economic change | It arrives within a generation |
| P5 discriminating prediction, new | UBI pressure tracks the decline in taxable layer revenue even with high employment. The job loss version of the theory says UBI pressure tracks unemployment instead | UBI pressure rises and falls with unemployment while taxable layer revenue is steady, or UBI pressure stays flat while taxable layer revenue collapses with employment high |
| Master falsification | If building is universal and cheap in 20 years, by late 2046, and incumbents still thrive at the same prices, the theory is dead at the root | - |

Status note (P2 is unproven, not confirmed). The paper
is explicit that Adobe's revenue is still growing, so P2
is unproven, not confirmed. The formalization agrees: the
derivative dD_r/dt is negative in the model, but the data
have not yet separated the AI effect from the business
cycle. Open O2. This was "Math result 8" in Formalization
01. It is not a Math result. It is a status note, and it is
labelled as one here.

Argument 13 (P3 is partly observed, and partly already
satisfied). Control attempts are already partly observed
in weaker forms, Reported result 5, section 4. That does
not confirm P3, because P3 is about ordering: control
before distribution. The ordering has not yet been tested,
because no state has adopted AI linked UBI. But P3 as
worded in Formalization 01, "no UBI before a serious
control attempt", is already satisfied in the weak sense
by the 2023 licensing proposals and later controls. That
is why P3 is restated per state above: the claim worth
testing is that each state tries control before it pays
distribution, not that control has ever been tried
anywhere.

Open O10 (P1 measurement). The draft thresholds in the
P1 row above are proposals, not the paper's. Del needs to
confirm, change, or drop them. No threshold is given in
the paper.

Open O11 (P4 and the master falsifier overlap). P4 says no
national AI linked UBI within 25 years. The master
falsifier says if building is universal and cheap in 20
years and incumbents still thrive, the theory is dead.
Those are different claims with different clocks, and they
should be tested separately.

Open O12 (P5 measurement). P5 needs a stated measure of
"UBI pressure": legislative proposals, party platforms, or
polling, stated in advance, and a stated measure of taxable
layer revenue and of unemployment, so the two theories can
be told apart on the same data. The paper's section 9
promises the next section will separate this theory from
the job loss version, but section 10 does not. P5 is the
separation, added here as a draft prediction for Del to
confirm.

## 9. Changelog

This section is housekeeping, moved here from the main
argument so the formalization is not interrupted by it.

Kappa. The Statement Design kappa threshold 1/20017 does
not appear in the UBI paper. The full text of the UBI paper
PDF was searched for "kappa" and for "20017": neither
appears. That threshold belongs to a different paper,
Statement Design Arbitrage, formulas draft section 15,
where it was layout uncertain in the PDF extraction. It is
not imported into this formalization, and it cannot be
verified from the UBI paper. Do not quote 1/20017 as a UBI
result. If Del wants that threshold checked, it needs its
own check against the Statement Design paper PDF glyphs,
not against this paper.

Naming. The paper calls the Brandon Thomas project
PhotoCraft in section 3 and "the ArtCraft case" in section 5.
The Barchart reference in the paper calls it ArtCraft, and
the Digital Trends reference calls the clones ArtCraft.
The name is unresolved in the paper itself. This file uses
PhotoCraft in Reported result 1, following section 3, and
flags the clash here. Del should confirm the name.

Numbering. Assumptions are numbered 1 to 4 in this file,
in order of first use. Formalization 01 called the
gradualness claim "Assumption 5" after the repo file. That
number is retired here; the claim is Assumption 4.

Labels changed from Formalization 01. "Price collapse"
is now "demand erosion at fixed price", Math result 1.
"Math result 7", the delay sum, is now Argument 11, and
the sum is corrected to the overlapping form. "Math result 8",
P2 unproven, is now a status note. "Model result" was
defined but unused in Formalization 01; it is used here
for Model result 1, the finite delay model. The discounted
cost form in v1 Argument 11 is replaced by Model result 1.

## 10. What was checked live

Gateway 127.0.0.1:8931/mcp, 169 tools listed, 2026-12-02.
The gateway was down at the start of this task and was
restarted; the first restart produced two gateway
processes, one died on address already in use, and the
surviving process served all backends.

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
- Science math_eval "6.76/1.13" = 5.982300884955753,
  prior year quarter. Science math_eval "6.76-6.76/1.13"
  = 0.7776991150442472, the increase, about 0.78 billion.
  SymKit evalf "6.76/1.13" = 5.98230088495575, agreeing.
  The v1 figures 0.8788 and 7.6388 as next quarter are
  corrected in section 2.
- Science math_eval "0.5/0.8" = 0.625, the exit threshold
  in Definition 8 at s(q) = 0.8.
- Science math_eval "1-0.8*0.8" = 0.3599999999999999,
  about 0.36, the residual demand floor under plateau
  K_cap = 0.8 and s(q) = 0.8.
- Science math_eval "log(15)/0.02" = 135.4025100551105,
  the finite delay T* in Model result 1. SymKit evalf
  "log(15)/0.02" = 135.40251005511, agreeing. Science
  math_eval "exp(0.02*135.4025)" = 14.999996983467152,
  about 15, confirming the threshold is met at T*.
- Pycodemath math_eval "0.95**10*(10-(1-0.95)*300)" =
  -2.99368469619190, negative, so waiting is cheaper at
  C_act = 300. Pycodemath math_eval
  "0.95**10*(10-(1-0.95)*100)" = 2.99368469619189,
  positive, so acting at once is cheaper at C_act = 100.
  Together these show the constant waiting cost model gives
  act now or never, not a finite delay.
- Pycodemath math_eval "max(75, 50) + 75" = 150, the
  overlapping delay in Argument 11. Science math_eval
  "75+50+75" = 200, the sequential illustration, kept for
  comparison.
- Science math_eval "2*log(9)*75" = 329.58368660043294,
  10 percent to 90 percent. SymKit evalf "2*log(9)*75" =
  329.583686600433, agreeing. Science math_eval
  "(log(9)+log(99))*75" = 509.42583206031065, 1 percent
  to 90 percent.
- Science math_eval "10/(1-0.95)" = 200, the discounted
  waiting cost sum in the v1 Argument 11 form, kept here
  only to show why that form gives act now or never.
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
from the business cycle, and the incumbent's price response
is not modelled: a(t) does not depend on p. Section 2.
O3. No threshold is given for "building is a mass
skill". Section 3.
O4. No measurement of leakage rates, mirror counts, or
home hardware capability for the control road. Section 4.
O5. No rule for the boundary between the layer that
thins and the still taxable AI, hardware, and energy
layer. Section 5.
O6. No employment equation: how fast L_old falls with
D_r, and what L_min is. Section 5.
O7. Premise P is unstated, and the funding clause is a
proposal. Del needs to state Premise P, confirm or change
Assumptions 1, 2, and 3, and say which states it applies
to. Section 6. Debt sustainability is also Open.
O8. The generational rate r = 1/75 per year is an
assumption, not a measurement, and the software rate and
the population rate are separate and neither is measured.
Section 7.
O9. The brake timing follows the paper's text, but no
brake time is measured, and fluency may overlap the other
brakes more than the paper allows. Section 7.
O10. P1 needs a stated threshold for meaningful use; the
draft thresholds in section 8 are proposals. Section 8.
O11. P4 and the master falsifier have different clocks
and should be tested separately. Section 8.
O12. P5, the discriminating prediction, needs stated
measures of UBI pressure, taxable layer revenue, and
unemployment. Section 8.
O13. Lean is a to do only. No Lean proof is claimed.
The logistic identities and the budget identity are
candidates for a small real proof once Mathlib is
installed; Mathlib is not installed, and nothing is
claimed here.

## 12. Draft choices Del needs to confirm or change

1. Premise P as Assumptions 1, 2, and 3 together:
distribution objective, instrument closure, and the
funding clause from the AI, compute, and energy layer.
Confirm, change, or reject each one, and say which
states it applies to.
2. The delay clock: years after the midpoint t0, where
a(t0) = 0.5, or years after adoption first passes 10
percent, which is 164.79 years before the midpoint.
The diagram in this file uses the midpoint clock, with
its horizontal axis starting at 0, and reaches 90
percent at 164.8 years after t0.
3. The adoption plateau K_cap, Definition 11: confirm,
change, or drop it. Without it the model assumes every
customer eventually adopts.
4. The finite delay model, Model result 1, with growing
waiting cost w(t) = w0 e to the power g t: confirm,
change, or drop it. Without it, Assumption 4 stays an
assumption, not a derivation.
5. The overlapping delay, Argument 11: max(75, 50) + 75
= 150 years for the illustration, against the sequential
200 years. Confirm the dependency structure, or replace
it with measured or argued times.
6. The P1 draft thresholds in section 8: 10,000 sustained
active users, 100 sustained contributors, 100
professionals doing paid work. Confirm, change, or drop.
7. The P5 discriminating prediction in section 8: confirm
it as a prediction of this theory, or drop it.
8. The shared symbol table across all seven
formalizations: proposed, not yet agreed. In this file,
population is Pop to avoid clashing with Premise P,
and F, G, r, tau, D, s, delta, and a(t) are local to
this file, with their clashes noted in the Symbols table.
9. Worked numbers, the Adobe arithmetic, the exit and
plateau examples, the brake times, and the discount
example are illustrations and Reported results, not
measurements.

## 13. What this file does not do

It does not push to GitHub. It does not deposit to
Zenodo. It does not start Theory 7, Connected Universes.
It does not import the Statement Design kappa threshold
1/20017 into UBI; section 9 explains why. It does not
claim UBI follows from the arithmetic alone. It does not
claim the novice has been found, the bleed has reached
revenue, or the delay has been measured. Those are the
paper's predictions, and they are listed as predictions
in section 8, with their falsifiers. It does not claim
UBI is mathematically inevitable. It does not claim the
PhotoCraft or ArtCraft name is settled; section 9 flags
the clash in the paper itself.

Diagram: formal-02-ubi.png, three panels: logistic
adoption with plateau K_cap = 0.8 against K_cap = 1, the
budget gap before and after the layer thins, and the delay,
sequential 200 years against overlapping 150 years with the
finite delay T* against the bleed rate g. Checked visually,
legible, no overlap.
