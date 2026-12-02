# Formalization 03: Time Is the Bottleneck

DRAFT ONLY. NOT FOR DEPOSIT. NOT VERIFIED AS ORIGINAL. CANON DRAFT v2 for this theory.
Del must read this himself before any deposit or publication.
This file replaces Formalization 02 as the working canon draft only
after Del reads it and approves it. Formalization 02 is kept untouched.

Source paper: Del's Theory of Time Is the Bottleneck, DOI
10.5281/zenodo.24618641, v3. Paper read in full, 2026-12-02.
This formalization is theory 2 of 7 in scope: Collective
Manifestation, Time Is the Bottleneck, AI Revolution, Why It Will
Never Be Good Enough, Two Infinites, UBI, Connected Universes. The
other five are not covered here.

What changed from Formalization 02: this version applies the
ChatGPT review Del pasted on 2026-12-02, all 13 sections. The
changes are: lambda_min is split into an observed minimum and a
physical floor lambda_floor(H); the thesis is narrowed to
interactive inference and agentic workloads; test time compute
uses a utility function U so the units match, and the unbounded
accuracy counterexamples are removed; the 2030 numbers are
labelled illustrative, not a forecast; the P3 crossing theorem
is corrected, two crossings are possible with different floors;
throughput bounds are separated from individual latency; KV
cache symbols are renamed and the read cost is stated as
M_KV-read(n); training is more amenable to parallelization, not
an escape; the Snell reference is updated to ICLR 2025; and the
proposed time to solution experiment is added as a next step.

Draft choices, not settled, for Del to confirm or change:
1. The decay model for P1 is a single exponential with a floor,
used as the test model, not as a fitted forecast. The 2030
numbers are labelled illustrative, not a forecast, as the
review recommends.
2. The utility function U in section 4 is the identity in the
worked examples, U(A) = A, so value is measured in accuracy
points and c is in accuracy points per second. Del may replace
U with a real value scale, for example dollars per accuracy
point, when one is chosen.
3. The bandwidth and energy worked numbers, 16 GB at 3 TB/s
and 0.5 J at 700 W, are illustrations, not measurements from
the paper.
4. The worked accuracy curve A(T) = 1 - e^{-T} is an
illustration, not a curve fitted to any model. The unbounded
curves ln(1+T) and T - e^{-T} are removed as accuracy
examples, because they leave the range 0 to 1.
5. Lean section is kept as a to do in the file, with no claim
of Lean assurance.

## The idea in plain words

RAM can be bought. Electricity can be generated and
contracted. Both scale with money, on roughly linear terms.
Time does not. That framing is powerful, but this version
narrows it to what the math supports.

Narrowed thesis, the claim this formalization defends: For
interactive inference and agentic workloads, time to verified
solution is the central operational performance measure.
Memory, bandwidth and energy constrain that performance,
while serial dependencies impose limits that additional
parallel hardware cannot simply eliminate.

What the narrowed thesis does NOT claim: that memory and
energy are never binding. A system with too little memory to
load a model may fail outright, and no amount of extra time
fixes that. Electricity is not always readily purchasable:
the paper's own IEA reference reports that about 20 percent
of planned data centre projects could face delays from grid
constraints, with new transmission lines taking four to eight
years to build in advanced economies. Memory and energy are
real constraints. They bind through time to solution, and
they can also bind by making a task impossible at all. The
serial depth claim is about a fixed reasoning process with a
genuine chain of dependent steps: adding parallel hardware
cannot eliminate the time spent waiting for those steps to
complete. That part is mathematically sound under the stated
assumptions, and this paper is strongest when it stays close
to it.

Time to solution is an outcome measure, not necessarily an
independent physical constraint. The paper's thought
experiment, strip time pressure away and resource constraints
soften, strip resources away and the system fails, shows
time matters. It does not show time is the only constraint.
This version keeps the distinction between an important idea
and an established mathematical law.

## Labels used in this file

Exactly four labels, no others. Do not use the word Proved
for a definition.

Definition: true because of how the terms are defined. Useful
as a filter or a measuring tool, not a discovery about the
world.
Math result: the conclusion follows from the stated
assumptions by the steps shown. If you accept the
assumptions, you must accept the conclusion.
Reported result: a result reported in a paper, with its
limits stated. It is not proved here, and it is not this
paper's own data.
Open: unmeasured, untested, or not yet decided. Named, not
hidden.

## Symbols

| Symbol | Plain meaning | Kind |
|---|---|---|
| T | Time to solution, wall clock from problem presentation to verified solution | Rate, seconds |
| Q | Queuing and retrieval time before the work, Q >= 0 | Rate, seconds |
| d | Serial depth, number of dependent steps in one chain, step i+1 cannot start until step i finishes | Count |
| lambda_i | Latency of step i, model forward pass, tool call, environment response | Rate, seconds |
| nu_i | Verification time for step i | Rate, seconds |
| V | Final verification time | Rate, seconds |
| lambda_obs_min | Minimum observed step latency, min over i of lambda_i, a measurement | Rate, seconds |
| lambda_floor(H) | Physical floor on a single step latency for hardware H, signal propagation, memory latency, a property of H and the workload | Rate, seconds |
| P_set | Set of dependency paths in a task graph | Set |
| W | Parallel width, number of parallel workers | Count |
| alpha | Serial fraction of a workload, by work, not by step count | Rate, 0 to 1 |
| W_serial, W_parallel | Serial work and parallelizable work, in the same work units | Count, work units |
| S(W) | Speedup from width W | Rate |
| S_inf | Speedup ceiling as W grows without bound | Rate |
| M_active | Bytes read per token | Count, bytes |
| BW, BW_max | Memory bandwidth, and its maximum | Rate, bytes per second |
| R_tok | Aggregate token throughput, tokens per second across the system | Rate, tokens per second |
| t_tok | Time per token for one sequence | Rate, seconds |
| E_tok | Energy per token | Rate, joules |
| P, P_max | Power cap, and its maximum | Rate, watts |
| N_context, C | Context length in tokens, and capacity in tokens | Count |
| n_passes | Number of serial passes when context exceeds capacity | Count |
| A(T) | Accuracy as a function of test time compute T, always in 0 to 1 | Rate, 0 to 1 |
| U | Utility function, converts accuracy into value, U(A(T)) is in value units | Function |
| c | Cost per second of test time, in the same value units as U | Rate, value per second |
| T* | Optimal test time | Rate, seconds |
| T_i(t) | Time on task i at calendar time t | Rate, minutes |
| F_i | Floor of task i, set by serial depth and latency | Rate, minutes |
| r_i | Time compression rate of task i | Rate, per year |
| B_KV | KV cache bytes per token per session | Count, bytes |
| N_layers | Number of transformer layers | Count |
| H_kv | Number of KV heads per layer | Count |
| d_h | Dimension of each head | Count |
| b_bytes | Bytes per stored element, 2 for fp16 | Count, bytes |
| M_activations | Activation and runtime memory | Count, bytes |
| M_KV-read(n) | KV bytes read when decoding at context length n | Count, bytes |

## 1. Time to solution and the serial floor

Definition. Time to solution:

T = Q + sum from i = 1 to d of (lambda_i + nu_i) + V

That is: queuing and retrieval, then each dependent step with
its latency and its verification, then final verification. The
steps are serial by definition: step i+1 cannot begin until
step i produces its output.
Status: Definition.

Definition. Two different minima, not one. lambda_obs_min =
min over i of lambda_i is the smallest latency actually
observed in a run. lambda_floor(H) is the physical floor for
hardware H: the fastest a step of this kind can run on H,
set by signal propagation, memory latency and network round
trips. An observed minimum is not necessarily the physical
floor. A run may never have hit the floor, and the floor
moves when H changes. This version keeps them separate.
The earlier formalization used one symbol for both. That
was wrong, and is corrected here.
Status: Definition.

Math result. Lower bound, for any hardware H and any parallel
width W:

T >= Q + V + d times lambda_floor(H)

Proof: each of the d dependent steps must complete, parallel
hardware cannot overlap them because of the dependency, and
each takes at least lambda_floor(H) on hardware H.
Status: Math result, conditional on the dependency chain
being real, that is, on step i+1 genuinely needing step i
output. If a step can be removed, cached or precomputed, d
falls, and the bound falls with it. The bound is about the
chain as stated, not about a chain that could be redesigned.
This is a lower bound, not proof that every AI task is
dominated by serial depth. A task with small d is not
dominated by d.

Math result. Critical path form, for a general dependency
graph. Let P_set be the set of dependency paths, and for a
path p let lambda_i,floor(H) be the floor latency of step i
on path p. Then:

T >= Q + V + max over p in P_set of sum over i in p of
lambda_i,floor(H)

The longest path determines the bound. A chain is the
special case where there is one path. This form lets real
agent systems be described, where some operations happen
simultaneously while others must wait.
Status: Math result, from the definitions above.

Worked instance, critical path, checked live 2026-12-02:
two paths through a task graph. Path 1 steps cost 20, 30
and 10 seconds, sum 60. Path 2 steps cost 20, 15 and 40
seconds, sum 75. pycodemath math_eval max(20+30+10,
20+15+40) = 75. The bound is set by path 2, the critical
path, even though path 1 is also serial. Counting steps
alone, both paths have 3 steps, would hide the difference.
Status: Math result, worked illustration.

Worked instance, the paper's, checked live 2026-12-02 and
carried from Formalization 02: A 50 step agent task at 20
seconds per step. pycodemath math_eval 50 times 20 = 1000.
science math_eval 50 times 20 = 1000, agrees. 1000 seconds
divided by 60 = 50/3, about 16.6667 minutes. The paper
says 16.7 minutes. Correct.
No amount of memory or power changes the 50. It changes
the 20, and only down to the latency floor.

Math result. Adding accelerators reduces lambda_i toward
lambda_floor(H), but cannot reduce d. Once lambda_i is near
the floor, further width buys nothing in time to solution.
Status: Math result, from the lower bound above.

Section 3.3 of the paper says time compounds
multiplicatively across the agent loop. That wording is
corrected here: time accumulates linearly across sequential
steps, as the sum above shows. Each step adds its latency.
Nothing multiplies.

## 2. Amdahl's law, by work, not by step count

Definition. Serial fraction by work:

alpha = W_serial divided by (W_serial + W_parallel)

where W_serial and W_parallel are work amounts in the same
units. Step counts are work amounts only when every step
does equal work. That assumption was not stated in the
earlier formalization. It is stated here.
Status: Definition.

Definition. Speedup from width W:

S(W) = 1 divided by (alpha + (1 - alpha)/W)

Status: Definition, Amdahl's law as usually formalized. The
paper itself notes it states the argument with one figure
and no equations, and the law as usually formalized is a
later rendering. The formula is Amdahl 1967 as later
rendered, not a formula from the paper.

Math result. Speedup ceiling, with edge cases stated:

S_inf = 1/alpha, provided 0 < alpha < 1.

Edge case alpha = 1: every step is serial, so S(W) = 1 for
every width W. Speedup is exactly 1. pycodemath math_eval
1/(1 + (1-1)/1000000) = 1, checked live 2026-12-02.
Edge case alpha = 0: nothing is serial, so S(W) = W, and
there is no finite Amdahl ceiling. The formula 1/alpha does
not apply. The earlier formalization gave the ceiling
without these conditions. That is corrected here.
Status: Math result.

Math result. Critical path and serial fraction are related,
not interchangeable. The critical path is the longest chain
of dependent steps in a dependency graph, measured in time.
The serial fraction alpha is the share of total work that
cannot be parallelized. A workload can have a long critical
path and a small alpha, if most work is parallel but one
long chain remains, or a large alpha and a short critical
path, if the work is mostly serial but each step is fast.
The paper should explain that distinction, and this version
states it. Amdahl's law does not automatically prove that
an actual AI agent has a particular serial fraction. That
needs measurements from real workloads.
Status: Math result, definitional distinction plus an Open
measurement gap, O1 below.

Worked instance, equal work, checked live 2026-12-02 and
carried from Formalization 02:
d = 50 serial steps, p = 10 parallelizable steps, equal work
per step. alpha = 50/(50+10) = 50/60 = 5/6. S_inf = 1/alpha
= 6/5 = 1.2. pycodemath math_verify: verify 1/(50/60) == 6/5,
VERIFIED symbolic. SymKit limit of S(W) as W to infinity =
6/5, agrees. At W = 1,000,000, S is about 1.19999976, just
below the ceiling, as expected.

Worked instance, unequal work, checked live 2026-12-02 and
carried from Formalization 02:
Same step counts, but serial steps cost 20 seconds each and
parallel steps cost 5 seconds each. Serial work = 50 times 20
= 1000. Parallel work = 10 times 5 = 50. alpha = 1000/(1000+50)
= 20/21, about 0.95238. S_inf = 21/20 = 1.05. pycodemath
math_eval and science math_eval agree on 1050/1000 = 1.05.
Step counts alone would have said 1.2. The work version says
1.05. The difference is the correction: counting steps
instead of work silently assumes every step costs the same,
which real workloads violate.

Math result. Money buys width, not depth. If d dominates,
S_inf tends to 1: doubling the hardware nearly doubles
nothing.
Status: Math result, from the ceiling above.

## 3. Resource bottlenecks are time bottlenecks, as lower bounds

The equations in this section are throughput bounds first.
They say how fast tokens can be produced in aggregate. They
do not automatically say how fast one user gets one token.
Three quantities must be kept apart: individual request
latency, time between tokens for one sequence, and total
tokens produced per second across the system. A system
producing 1,400 tokens per second in aggregate may be
serving many users at once. That does not mean every user
receives one token every 0.714 milliseconds.

(a) Memory bandwidth. For a model with M_active bytes read
per token and bandwidth BW:

t_tok >= M_active / BW_max

for one sequence, and in aggregate:

R_tok <= BW_max / M_active

This is a lower bound on per token time, and an upper bound
on aggregate throughput, not an equality. Equality holds
only when the system is fully bottlenecked on bandwidth.
Status: Math result, conditional on BW_max being the binding
maximum. If another constraint is slower, it binds instead.

Worked illustration, checked live 2026-12-02, numbers are
illustrations, not from the paper: M_active = 16 GB,
BW = 3 TB/s. pycodemath math_eval 16 times 10^9 divided by
3 times 10^12 = 2/375, about 0.0053333 seconds, 5.33 ms per
token, as a lower bound. Aggregate: pycodemath math_eval
3 times 10^12 divided by 16 times 10^9 = 375/2, 187.5
tokens per second at most, if bandwidth binds.

(b) Energy. With power cap P and energy per token E_tok:

t_tok >= E_tok / P_max

for one sequence, and in aggregate:

R_tok <= P_max / E_tok

Again a lower bound on per token time, and an upper bound
on aggregate throughput, not an equality. Energy is the
budget. Time is the currency.
Status: Math result, same condition as (a).

Worked illustration, checked live 2026-12-02, numbers are
illustrations, not from the paper: E_tok = 0.5 J, P = 700 W.
pycodemath math_eval 0.5/700 = 0.0007142857 seconds, 0.714 ms
per token, as a lower bound. Aggregate: pycodemath math_eval
700/0.5 = 1400 tokens per second at most, if power binds.
In this illustration bandwidth binds first, 187.5 is less
than 1400, so the bandwidth bound is the tighter one. Which
bound binds depends on the numbers, and must be checked per
system, not assumed.

(c) Capacity. If context length N_context exceeds capacity C,
the task requires n_passes = ceil(N_context/C) serial
passes, adding delta T = (n_passes - 1) times
(lambda_pass + nu_pass). "Not enough memory" shows up as
"the solution took too long". But it can also show up as
outright failure: a model that cannot be loaded, or a
context that cannot be held, does not solve the task at
all, however long it is given. Section 4.3 of the paper
says the failure mode is degradation, not a hard stop.
That is too narrow. Both failure modes exist, and this
version states both.
Status: Math result, from the definitions of N_context, C
and serial passes, plus the failure mode correction.

(d) Electricity is not always purchasable. Section 1 of
the paper says a lab short on power signs a contract and
the market clears. The IEA reference the paper itself
cites says about 20 percent of planned data centre projects
could face delays from grid constraints, with new
transmission lines taking four to eight years to build in
advanced economies. A contract does not conjure a grid
connection. This version states the grid constraint
alongside the purchase claim, and treats it as a limit on
total deployed capacity, which is distinct from the time
to solve one problem, but real all the same.
Status: Reported result, IEA Energy and AI 2025, as cited
in the paper, section 1.

## 4. Test time compute as an exchange rate, units fixed

Definition. Accuracy A(T) is a number in 0 to 1, increasing
in test time compute T. Cost is c per second, measured in
value units. The decision is:

max over T >= 0 of { U(A(T)) - c times T }

where U converts accuracy into value, so U(A(T)) is in
value units and c is in the same value units per second.
Status: Definition. The earlier formalization wrote
max { A(T) - cT }, subtracting dollars per second from a
dimensionless accuracy percentage. That has mismatched
units, and is corrected here. If U is the identity,
U(A) = A, then value is measured in accuracy points and c
is in accuracy points per second. That is the convention
in the worked examples below, stated so it can be replaced
when Del chooses a real value scale.

Math result. Optimality condition. If U and A are
differentiable, an interior optimum T* > 0 satisfies:

U'(A(T*)) times A'(T*) = c

The marginal value of one more second of test time equals
its cost. If the left side is below c at T = 0, the optimum
is at the boundary, T* = 0: spend nothing, because the
first second already costs more than it buys.
Status: Math result, from differentiating the objective.

Math result, corrected, E12 restated. A finite global
optimum exists when A is bounded in 0 to 1, U is continuous
and bounded on 0 to 1, and c > 0. Then U(A(T)) stays
bounded while cT grows without bound, so
U(A(T)) - cT tends to minus infinity as T tends to
infinity, and a finite global maximizer exists. It may be
at T* = 0, not at an interior point. Concavity alone does
NOT give an interior optimum. An interior optimum needs
the marginal conditions: the marginal value starts above
cost, U'(A(0)) times A'(0) > c, and falls below cost at
some finite T. The earlier formalization claimed a strictly
concave A could have no finite maximizer. That claim relied
on A(T) = T - e^{-T}, which grows without limit and is not
a valid accuracy in 0 to 1, and on A(T) = ln(1+T), which
exceeds 1 once T > e - 1, about 1.718 seconds. Both
counterexamples are removed as accuracy examples. They are
invalid here, and the "no finite maximizer" claim goes
with them. What survives, and matters, is the distinction
between a zero time optimum and an interior optimum.
Status: Math result, conditional on the stated
assumptions. The boundedness argument is checked live
below: at T = 100, A = 1 - e^{-100}, c = 0.1, the
objective is about -9, already far below its value at
T = 0, which is 0.

Worked optima, checked live 2026-12-02, curves are
illustrations, not fitted to any model, and both stay in
0 to 1:

Example 1, interior optimum. A(T) = 1 - e^{-T}, U is the
identity, c = 0.1 accuracy points per second. A'(T) =
e^{-T}. A'(0) = 1 > 0.1, and A'(T) falls below 0.1 at
T = ln 10. Solve e^{-T} = 0.1: pycodemath math_eval gives
T = 2.30258509299405, SymKit solve gives the same,
2.30258509299405, agrees. So T* = ln 10, about 2.30
seconds.

Example 2, zero optimum. Same A(T) = 1 - e^{-T}, c = 2.
A'(0) = 1, which is below c = 2. The marginal value never
reaches cost, so T* = 0. A finite global optimum exists,
at the boundary. This is the correct form of the "optimum
at zero" case from Formalization 02, now with a valid
bounded accuracy curve.

Math result. When the interior conditions hold, test time
scaling is a purchase of accuracy with time, at exchange
rate U'(A(T)) times A'(T).
Status: Math result, conditional on the conditions above.

Open. U is not measured. No value scale for accuracy has
been chosen, and c in value units per second is therefore
also unmeasured. The worked examples use the identity
U(A) = A as a placeholder. A real U, for example dollars
per accuracy point on a named task, would change every
T* number. That is open item O4 below.

## 5. The predictions as curves, P1 to P3

Definition. Time compression curve with floor F_i and rate
r_i:

T_i(t) = F_i + (T_i0 - F_i) times e^{-r_i t}

where t is calendar time, T_i0 is the starting time on task
i, F_i is the floor set by serial depth and latency, and r_i
is the compression rate. Easy task: low F, fast r. Hard task:
higher F, slower r. Frontier task: F near 0 but never attained
in finite time.
Status: Definition, a model form chosen for the predictions,
not a result from the paper. The paper's Figure 1 is
schematic. The frontier curve in that figure is drawn
roughly as a straight declining line, while the other two
curves bend toward their floors. Using exponential models
for both curves is a modelling choice made here, not
something established by the original diagram.

Math result. Shape of the exponential. T_i'(t) = -r_i
times (T_i0 - F_i) times e^{-r_i t}, which is below 0, so
the curve falls. T_i''(t) = r_i squared times (T_i0 - F_i)
times e^{-r_i t}, which is above 0, so the curve is convex
and flattens: the fastest decrease is at the start, then
improvement slows. SymKit diff of 360 times e^{-r t} gives
-360 r e^{-r t} and second derivative 360 r squared
e^{-r t}, checked live 2026-12-02. The paper's prose in
section 8 says the decline is slow at first and then in a
collapse. That is the opposite shape: slow first, then
fast. The prose and the exponential model do not agree.
Either the model form must change, for example to a curve
with an accelerating rate, or the prose must change. This
is open item O6 below.
Status: Math result, about the model form.

P1, the collapse. Math result, conditional on the curve
form: T_i(t) is decreasing and convex, approaching F_i.
Status: Math result, from the exponential form. The paper's
claim that it falls for easy and hard tasks alike is a claim
about the parameters, not a point forecast.

P1 worked example, checked live 2026-12-02 and carried
from Formalization 02, and it does NOT fit one fixed rate.
The paper's worked example: a hard task that took 360
minutes in 2020 takes about 240 minutes in 2025, and
between 0 and 5 minutes by 2030. Fit a single exponential
with floor 0: T(5) = 360 times e^{-5r} = 240, so
r = -ln(2/3)/5 = 0.0810930216216329 per year, pycodemath
math_eval. Then T(10) = 360 times e^{-10r} = 160 minutes,
pycodemath math_eval and science math_eval agree, 160.0.
The paper says 0 to 5 minutes by 2030. 160 is not 0 to 5.
The rate needed to reach 5 minutes by 2030 is
r = ln(360/5)/10 = 0.427666611901606 per year, pycodemath
math_eval, more than 5 times faster than the 2020 to 2025
rate. With a floor of 5 minutes the numbers barely move:
T(10) is about 160.5 minutes.
Status: Math result, about the example numbers. Del's
choice, following the review's recommendation: the 2030
numbers are labelled ILLUSTRATIVE, not a forecast, until
they are fitted to real benchmark measurements. The
direction of the claim, times fall, is not refuted by
this. The specific numbers, 360 to 240 to 0 to 5, do not
fit the curve form the formalization uses. This is a
finding, not a refutation, and it is open item O6 below.

P2, the frontier never ends. For the frontier task,
T_f(t) > F_f for all finite t, and the frontier is
redefined as tasks above the current curve. There is no
date at which the hardest posed problems are cheap.
Status: Open, close to tautological unless "frontier task"
is fixed independently of the curve. The paper concedes
the frontier is redefined upward as each one falls. A
recursive definition cannot fail, so P2 as stated is hard
to falsify. Fixing the frontier task independently, for
example by naming a fixed benchmark set in advance, would
make it testable. That is open item O7 below.

P3, the singularity point, CORRECTED. Formalization 02
said two exponential curves with different rates cross at
most once. That is false when the two tasks have different
floors, because a separate F_i is defined for every task.
Counterexample, from the review, checked live
2026-12-02: T_h(t) = 0.5 + 4 e^{-2t} and
T_f(t) = 3 e^{-t}. At t = ln 2, about 0.6931, both equal
1.5. At t = ln 4, about 1.3863, both equal 0.75.
pycodemath math_eval: 0.5 + 4 e^{-2 ln 2} = 1.5,
3 e^{-ln 2} = 1.5; 0.5 + 4 e^{-2 ln 4} = 0.75,
3 e^{-ln 4} = 0.75. SymKit solve of
0.5 + 4 e^{-2t} = 3 e^{-t} returns both solutions,
0.693147180559945 and 1.38629436111989. Two crossings,
not one. At t = 0, T_h = 4.5 and T_f = 3, so the hard
task starts above the frontier, falls below it at the
first crossing, and rises above it again at the second,
since T_h tends to 0.5 and T_f tends to 0. The
unrestricted at most once statement is disproved.
Status: Math result, a disproof of the old claim, with
the counterexample verified live.

Math result. One crossing, with a common floor. If both
curves share one asymptotic floor F, T_h = F + a_h
e^{-r_h t} and T_f = F + a_f e^{-r_f t}, with r_h not
equal to r_f, then their difference is a_h e^{-r_h t} -
a_f e^{-r_f t}, which is zero at most once, at the t
solving e^{(r_f - r_h) t} = a_f / a_h. So the at most
once result holds under a common floor assumption, and
that assumption must be stated, not assumed silently.
Status: Math result, conditional on the common floor.
The paper's example puts the crossing around 2030. That
date comes from the P1 worked example, which section 5
above shows does not fit one fixed rate and is now
labelled illustrative, so the 2030 date inherits open
item O6.

## 6. The Cache Wall link

Definition. KV cache bytes per token per session:

B_KV = 2 times N_layers times H_kv times d_h times
b_bytes

where N_layers is layers, H_kv is KV heads per layer, d_h
is head dimension, b_bytes is bytes per stored element, and
the factor 2 is one key vector plus one value vector per
token per layer. The symbols are renamed in this version:
L for layers is now N_layers, L for context length is now
N_context, and A for activation memory is now
M_activations. The earlier formalization used L for both
layers and context length, and A for both accuracy and
activation memory. That is corrected here.
Status: Definition, from the Cache Is the Wall
formalization, section 12, which is out of scope for this
theory except as a link. The full Cache formalization is a
separate theory.

Worked instance, checked live 2026-12-02: Llama 3.1 8B,
N_layers = 32, H_kv = 8, d_h = 128, b_bytes = 2 for fp16.
2 times 32 times 8 times 128 times 2 = 131,072 bytes per
token. pycodemath math_eval and science math_eval agree.
That is 128 KiB per cached token per session.
Status: Math result.

Definition. KV read cost. Storage is not memory traffic.
The cache stores the key and value vectors for previous
tokens. During ordinary full attention decoding, a new
token attends to the previous cached keys and values, so
the amount of KV data read grows with context length.
Approximate model for ordinary full attention:

M_KV-read(n) approx n times B_KV

where n is the current context length. At n = 131,072
tokens, M_KV-read is about 131,072 times 131,072 =
17,179,869,184 bytes, pycodemath math_eval, about 16 GiB
read for one decoding step in this approximate model.
This is an approximate model, not a universal identity:
optimized attention implementations, sliding windows,
and sparse attention read less. The earlier formalization
said more cache per token means more bytes read per token.
That is too vague, and is replaced by the formula above.
Total cache stored at context n is C(n) = B_KV times n,
and the context ceiling is n_max = (M - W_q -
M_activations) divided by (s times B_KV), where s is
concurrent sessions. The cache grows linearly with
context, so it is a time variable as well as a memory
variable: more KV bytes read per token means more time
per token, by section 3(a).
Status: Math result, from the definitions above and
section 3(a), with the approximation stated.

## 7. Training, the conceded exception, narrowed

Reported result. Training is the strongest counterexample
and the exception that clarifies the rule, in the paper's
own words. But the paper's wording, that training escapes
the time bottleneck entirely, goes too far. Training also
has serial dependencies between optimization steps, even
though substantial computation within those steps can be
parallelized. The corrected statement: training is more
amenable to parallelization than inference and agentic
work, not free of the bottleneck. Frontier training is
what a field looks like when it can buy much of its way
out of the time bottleneck with width. Inference and
agentic problem solving, where serial depth dominates, are
where it cannot. Training time is still the industry's
most complained about constraint, and iteration speed
governs research velocity.
Status: Reported result, the paper's own concession,
section 7, with the review's correction applied.

## 8. What this formalization shows, and what it does not

Definition:
- Time to solution, serial depth, critical path, Amdahl
fractions by work, the bandwidth and energy throughput
bounds, the test time optimum problem with utility U, the
exponential curve form, the KV cache formula and the KV
read cost. These make the claim checkable. They are not
discoveries about the world.

Math result:
- The serial floor T >= Q + V + d times lambda_floor(H),
and the critical path form T >= Q + V + max over paths
of the summed floor latencies. Money buys width, not
depth.
- The Amdahl ceiling S_inf = 1/alpha for 0 < alpha < 1,
1 for alpha = 1, and no finite ceiling for alpha = 0.
1.2 for d = 50, p = 10 with equal work, and 1.05 for the
same step counts with unequal work, 20 second serial
steps against 5 second parallel steps.
- Bandwidth and energy give lower bounds on time per
token, 5.33 ms and 0.714 ms in the worked illustrations,
and aggregate throughput bounds 187.5 tokens per second
from bandwidth and 1400 from power in those
illustrations, so bandwidth binds there.
- The test time optimum: with A bounded in 0 to 1, U
continuous and bounded, and c > 0, a finite global
optimum exists, and it may be at T* = 0. An interior
optimum needs U'(A(T*)) times A'(T*) = c, with marginal
value starting above cost and falling below it. Worked
optima with A(T) = 1 - e^{-T}: T* = ln 10, about 2.30
seconds, at c = 0.1, and T* = 0 at c = 2.
- The P1 worked example does not fit one fixed
exponential rate: 360 to 240 in 5 years predicts 160
minutes in 2030, not 0 to 5. The 2030 numbers are now
labelled illustrative.
- The exponential shape falls fastest first and then
flattens, T' < 0 and T'' > 0, which is the opposite of
the paper's prose, slow first then a collapse.
- The P3 at most once claim is false with different
floors: the review's counterexample crosses twice, at
t = ln 2 and t = ln 4, both verified live. With a common
floor, at most one crossing holds.
- The KV cache for Llama 3.1 8B is 131,072 bytes per
token, and M_KV-read(n) is about n times B_KV for
ordinary full attention.

Reported result:
- OpenAI o1 scored 74 percent on AIME 2024 against
GPT-4o about 12 to 13 percent. That comparison alone
does not isolate test time compute from all other
differences between the models. Reported in the paper,
section 5, not independently rechecked here.
- Snell et al. showed compute optimal test time scaling
can outperform a about 14 times larger model, on
particular reasoning tasks and experimental conditions,
in a FLOPs matched evaluation, where the smaller base
model attains somewhat non-trivial success rates. Not
every AI workload. Reported in the paper, section 5,
not independently rechecked here.
- Speculative decoding gives 2 to 3 times acceleration
with identical outputs, Leviathan et al. 2023, on
T5-XXL against the standard T5X implementation. Not a
universal performance improvement. Reported in the
paper, section 5, not independently rechecked here.
- IEA Energy and AI 2025: data centre electricity demand
415 TWh in 2024, projected about 945 TWh by 2030, and
about 20 percent of planned projects at risk of delay
from grid constraints. Reported in the paper, section 1,
not independently rechecked here.
- Training parallelizes unusually well, the paper's own
concession, section 7, narrowed as in section 7 above.

Open:
- Serial depth d is not measured for real tasks. The
lower bound is only as good as the serial depth estimate.
- lambda_floor(H) is hardware dependent and unmeasured
per hardware generation. The floor moves with
technology, so "time is a law" is too strong as stated.
It is a law given a latency floor, and the closing line
"Time is a law" is rhetoric, not a proven physical law.
- A(T) is task dependent and not generally concave. Real
curves can have thresholds. U is unmeasured.
- The frontier is defined recursively, so P2 is close to
tautological unless the frontier task is fixed
independently.
- The P1 worked example rate inconsistency, O6 below,
and the shape mismatch between prose and exponential.
- The 2030 singularity date, which inherits O6.
- The paper's closing line, "Time is a law", is a slogan,
not a formula. It is not formalized here.

## 9. Open items, named rows

| # | Open item | What would close it |
|---|---|---|
| O1 | d not measured for real tasks | Measure serial depth on real agent tasks, with dependencies mapped, see section 14 |
| O2 | lambda_floor(H) hardware dependent and unmeasured per generation | State the floor per hardware generation, remeasure as hardware changes |
| O3 | A(T) shape unmeasured, concavity assumed | Measure accuracy against test time on real tasks, check for thresholds |
| O4 | U unmeasured, c in value units unmeasured | Choose a value scale, for example dollars per accuracy point on a named task, then measure c |
| O5 | Frontier defined recursively, P2 near tautology | Fix a frontier benchmark set in advance, independent of the curve |
| O6 | P1 worked example does not fit one fixed rate, and exponential shape contradicts the prose | Del decides: keep 2030 numbers as illustration, refit with an accelerating rate, or change the curve form |
| O7 | Singularity date 2030 inherits O6, and P3 needs a common floor | Refit P1, then recompute the crossing t* under a stated common floor, or drop the at most once claim |
| O8 | o1, Snell, speculative decoding, IEA numbers not rechecked against primary sources | Check them against their primary sources |
| O9 | Lean proof needs Mathlib | Install Mathlib, 1 to 2 GB, then prove the floor and ceiling in Lean |
| O10 | Decay model single exponential unconfirmed | Del confirms the exponential form or changes to another curve form |
| O11 | Worked accuracy curve is an illustration | Del confirms it as an illustration or replaces it with a fitted curve |
| O12 | "Time is a law" not formalized | Del states what, if anything, the slogan means as a formula, or drops it |
| O13 | Critical path vs serial fraction distinction unmeasured | Measure both on the same real workloads and report them separately |
| O14 | Throughput vs latency distinction unmeasured | Report individual latency and aggregate throughput separately on real systems |

## 10. Falsifiers, corrected

1. Plateau. A fixed task's T_i(t) stays well above F_i for
a sustained period while capability otherwise advances.
2. Frontier floor. The hardest posed problems become cheap:
T_f(t) reaches F_f in finite time, with no new frontier task
above it, on a frontier set fixed in advance, see O5.
3. Width wins. A workload with large d achieves S(W) much
larger than the Amdahl ceiling, which would mean the serial
depth model is wrong. Note the corrected form: the ceiling
is 1/alpha by work, not 1 + p/d by step count, unless steps
have equal work, and the edge cases alpha = 1 and alpha = 0
apply.
4. Test time optimum fails. Measured U(A(T)) - cT has no
interior optimum where the formalization predicts one,
because the marginal value at T = 0 is below c, or never
falls below c, on a task where the conditions were claimed
to hold. Note the corrected form: the failure is about the
interior optimum, not about the existence of any finite
global optimum, which follows from bounded accuracy and
c > 0.
5. The P1 collapse fails. A fixed task's time on task does
not fall, or falls and then plateaus well above its floor,
while capability advances.
6. Memory failure. A task fails outright for lack of memory
to load the model or hold the context, however long it is
given. This falsifies the strong form of the thesis, that
memory never binds, while leaving the narrowed thesis
standing.

## 11. Lean check, to do only

Lean LSP MCP, Lean 4.36.0, no Mathlib, project
/home/hatch/lean-test-proj. Live check carried from
Formalization 02, 2026-12-02:

example (50 * 20 : Nat) = 1000 := rfl: success true,
no diagnostics. This is a calculator check, nothing more.

Plain result: Lean without Mathlib adds no assurance right
now. The floor inequality, the Amdahl ceiling, the
critical path bound and the optimum conditions need real
number lemmas and the ring tactic, which need Mathlib. Do
not claim a Lean proof of any result in this file until
Mathlib is installed, 1 to 2 GB, and a real proof passes.
That is an open item, O9 above, not a finished proof. This
section is a to do, kept in the file so the gap is visible,
and dropped from anything public.

## 12. References, to complete

- Amdahl, Gene M. Validity of the Single Processor Approach
to Achieving Large Scale Computing Capabilities. AFIPS
Conference Proceedings 30, 1967, pp. 483 to 485. The paper
states the argument with one figure and no equations. The
law as usually formalized is a later rendering.
- IEA. Energy and AI. Paris, April 2025. Numbers quoted in
section 8 above are Reported, not rechecked. The grid
constraint, about 20 percent of planned projects at risk
of delay, is in the same report and is now stated in
section 3(d).
- Kwon et al. Efficient Memory Management for Large Language
Model Serving with PagedAttention. SOSP 2023,
arXiv:2309.06180.
- Leviathan et al. Fast Inference from Transformers via
Speculative Decoding. ICML 2023, arXiv:2211.17192. The
2 to 3 times result is on T5-XXL against the standard
T5X implementation, not a universal improvement.
- OpenAI. Learning to Reason with LLMs, o1 launch note,
12 September 2024. OpenAI o1 System Card, December 2024.
The 74 percent against about 12 percent comparison does
not isolate test time compute from other model
differences.
- Snell et al. Scaling LLM Test-Time Compute Optimally can
be More Effective than Scaling Model Parameters. Published
as a conference paper at ICLR 2025, proceedings.iclr.cc,
arXiv:2408.03314. Updated from the arXiv preprint alone,
as the review recommends. The 14 times comparison is for
particular reasoning tasks in a FLOPs matched evaluation,
where the smaller base model attains somewhat non-trivial
success rates.

No reference in this file is presented as complete unless it
says Verified above. The o1, Snell, speculative decoding
and IEA numbers are Reported, not rechecked, see O8.

## 13. Paper edits for the revised manuscript

These are the review's recommended edits to the original
paper, recorded here so the next manuscript revision can
apply them. They are not applied to the published v3 paper
by this file.

Abstract: narrow the claim to interactive inference and
agentic workloads, as in the narrowed thesis above.
Section 1: qualify the claim that memory and electricity
scale readily with money; state the IEA grid constraint.
Section 3.1: distinguish serial depth from the time taken
by individual steps; use lambda_floor(H) and the critical
path form.
Section 3.3: replace multiplicative time compounding with
linear accumulation across sequential steps.
Section 4.1: distinguish aggregate throughput from
individual token latency; state R_tok bounds separately.
Section 4.3: acknowledge that insufficient memory can
cause outright failure, not just delays.
Section 5: distinguish test time compute improvements from
improvements caused by different model training, for the
o1 comparison.
Section 7: say training is more amenable to
parallelization, not that it escapes the bottleneck
entirely.
Section 8: make the 2030 prediction explicitly
illustrative until fitted to measurements; make the prose
shape agree with the curve model, or change the curve
model.
Conclusion: treat "Time is a law" as rhetoric rather than
a proven physical law.

## 14. Next step: the time to solution experiment, Open

The formalization has many correct equations, but almost
none of the important parameters have been measured
against real agent workloads. The next stage is an
evidence revision, not another expansion of the theory.
Proposed experiment, from the review, recorded here as
an Open next step:

1. Create a fixed benchmark. Choose 50 to 100 agent tasks
with known, objectively verifiable solutions.
2. Record every operation. Record model calls, tool calls,
environment responses, verification, queueing and elapsed
time.
3. Measure dependency depth. Construct a dependency graph
and identify the longest serial path, the critical path,
for each task.
4. Vary parallel width. Run equivalent workloads with
different numbers of available workers while preserving
correctness requirements.
5. Measure the physical resources. Record memory bandwidth,
energy consumption, power, hardware configuration and
aggregate throughput, and report individual latency and
aggregate throughput separately.
6. Compare results. Measure median and 95th percentile
time to verified solution, alongside success rates.
Record failed tasks too. Measuring only successful tasks
could make a system appear faster simply because its more
difficult attempts disappeared from the measurements.
This would test whether serial depth actually predicts the
time required to solve agent tasks, rather than simply
assuming that it does. It would produce a dataset other
researchers can reproduce and challenge.

## Live check log, 2026-12-02

Gateway 127.0.0.1:8931/mcp, 14 backends, 168 tools.
Gateway process was running at the start of this task,
checked live, no restart needed.

- pycodemath math_eval 0.5+4*exp(-2*log(2)): 1.5
- pycodemath math_eval 3*exp(-log(2)): 3/2, 1.5, verified
- pycodemath math_eval 0.5+4*exp(-2*log(4)): 0.75
- pycodemath math_eval 3*exp(-log(4)): 3/4, 0.75, verified
- pycodemath math_eval 0.5+4*exp(-2*0): 4.5
- pycodemath math_eval 3*exp(0): 3
- SymKit math solve 0.5+4*exp(-2*t) = 3*exp(-t): both
solutions 0.693147180559945 and 1.38629436111989, that is
ln 2 and ln 4, agrees with the pycodemath values above
- SymKit math diff of 360*exp(-r*t) with respect to t:
-360*r*exp(-r*t), below 0
- SymKit math diff, second order, of 360*exp(-r*t):
360*r^2*exp(-r*t), above 0, so the curve flattens
- pycodemath math_eval (1-exp(-100)) - 0.1*100: about -9,
the objective is far below its value 0 at T = 0, as the
bounded accuracy argument requires
- pycodemath math_eval solve exp(-T) = 0.1 for T:
2.30258509299405, ln 10
- pycodemath math_eval 700/0.5: 1400 tokens per second
at most from power
- pycodemath math_eval 3*10^12/(16*10^9): 375/2, 187.5
tokens per second at most from bandwidth
- pycodemath math_eval 131072*131072: 17179869184 bytes,
about 16 GiB, M_KV-read at n = 131072
- pycodemath math_eval 2*32*8*128*2: 131072
- pycodemath math_eval 16*10^9/(3*10^12): 2/375, about
0.0053333 seconds, 5.33 ms
- pycodemath math_eval 0.5/700: 0.0007142857 seconds,
0.714 ms
- pycodemath math_eval 1/(1 + (1-1)/1000000): 1, the
alpha = 1 edge case, speedup exactly 1
- pycodemath math_eval max(20+30+10, 20+15+40): 75, the
critical path example
- pycodemath math_eval log(2): 0.693147180559945
- pycodemath math_eval log(4): 1.38629436111989
- Carried from Formalization 02, checked live 2026-12-02:
50*20 = 1000, 1000/60 about 16.6667, Amdahl 1.2 and 1.05,
360 to 240 predicts 160 minutes in 2030, rate for 5
minutes 0.427666611901606 per year, 2*32*8*128*2 = 131072

Tools NOT used: scicomp-neural, molecular analyze_temperature
and compute_rdf, MCP Scientific Calculator in the gateway.
Snell ICLR 2025 confirmed by web search 2026-12-02:
published as a conference paper at ICLR 2025, 14 times
larger model comparison in a FLOPs matched evaluation on
problems where the smaller base model attains somewhat
non-trivial success rates.
