# Formalization 02: Time Is the Bottleneck

DRAFT ONLY. NOT FOR DEPOSIT. NOT VERIFIED AS ORIGINAL. CANON DRAFT v1 for this theory.
Del must read this himself before any deposit or publication.
This file is theory 2 of 7 in scope: Collective Manifestation, Time Is
the Bottleneck, AI Revolution, Why It Will Never Be Good Enough, Two
Infinites, UBI, Connected Universes. The other five are not covered here.

Source paper: Del's Theory of Time Is the Bottleneck, DOI
10.5281/zenodo.24618641, v3. Paper read in full, 2026-12-02.
Earlier formalization this builds on:
~/workspace/formulizations/11_time_bottleneck.md and
FORMULAS_CORRECTED_2026-12-01.md section 11. Earlier check:
formulizations-check-2026-12-01.md, error E12, fixed here.
Pax walkthrough: The_Math_Step_by_Step.pdf section 11, read and compared.

What changed from the earlier formalization: Proposition 3 is
restated with the marginal conditions E12 requires, so concavity
alone no longer claims a finite optimum. Amdahl fractions are
defined by work, not step counts, with a worked example showing
the two give different answers. Bandwidth and energy are stated
as lower bounds, not equalities. The P1 worked example is checked
against the exponential curve model, and it does not fit one
fixed rate. That finding is stated in section 5, not hidden.

Draft choices, not settled, for Del to confirm or change:
1. The decay model for P1 is a single exponential with a floor:
T_i(t) = F_i + (T_i0 - F_i) e^{-r_i t}. It is used as the test
model, not as a fitted forecast.
2. The worked accuracy curves A(T) = 1 - e^{-T} and A(T) = ln(1+T)
are illustrations, not curves fitted to any model.
3. The bandwidth and energy worked numbers, 16 GB at 3 TB/s and
0.5 J at 700 W, are illustrations, not measurements from the paper.
4. Lean section is kept as a to do in the file, with no claim of
Lean assurance.

## The idea in plain words

RAM can be bought. Electricity can be generated and contracted.
Both scale with money. Time does not. A reasoning chain whose
step n+1 depends on step n cannot be parallelized away, only
waited through. The paper says the binding constraint on AI
problem solving is time to solution: the wall clock time from
posing a problem to having a verified answer. Memory bandwidth
matters only because it sets token latency. Energy matters
because a power cap limits how much computation completes per
unit time. The field's celebrated advances, distillation, caching,
test time compute, speculative decoding, are mostly ways of
buying back time. The paper's thesis is that the field should
measure, price and optimize time to solution the way it now
measures FLOPs and watts.

## Labels used in this file

Exactly four labels, no others. Do not use the word Proved for a
definition.

Definition: true because of how the terms are defined. Useful as
a filter or a measuring tool, not a discovery about the world.
Math result: the conclusion follows from the stated assumptions
by the steps shown. If you accept the assumptions, you must
accept the conclusion.
Reported result: a result reported in a paper, with its limits
stated. It is not proved here, and it is not this paper's own data.
Open: unmeasured, untested, or not yet decided. Named, not hidden.

## Symbols

| Symbol | Plain meaning | Kind |
|---|---|---|
| T | Time to solution, wall clock from problem presentation to verified solution | Rate, seconds |
| Q | Queuing and retrieval time before the work, Q >= 0 | Rate, seconds |
| d | Serial depth, number of dependent steps, step i+1 cannot start until step i finishes | Count |
| lambda_i | Latency of step i, model forward pass, tool call, environment response | Rate, seconds |
| nu_i | Verification time for step i | Rate, seconds |
| V | Final verification time | Rate, seconds |
| lambda_min | Physical floor on a single step latency, signal propagation, memory latency | Rate, seconds |
| W | Parallel width, number of parallel workers | Count |
| alpha | Serial fraction of a workload, by work, not by step count | Rate, 0 to 1 |
| W_serial, W_parallel | Serial work and parallelizable work, in the same work units | Count, work units |
| S(W) | Speedup from width W | Rate |
| S_inf | Speedup ceiling as W grows without bound | Rate |
| M_active | Bytes read per token | Count, bytes |
| BW, BW_max | Memory bandwidth, and its maximum | Rate, bytes per second |
| t_tok | Time per token | Rate, seconds |
| E_tok | Energy per token | Rate, joules |
| P, P_max | Power cap, and its maximum | Rate, watts |
| L, C | Context length in tokens, and capacity in tokens | Count |
| n_passes | Number of serial passes when context exceeds capacity | Count |
| A(T) | Accuracy as a function of test time compute T | Rate, 0 to 1 |
| c | Cost per second of test time | Rate |
| T* | Optimal test time | Rate, seconds |
| T_i(t) | Time on task i at calendar time t | Rate, minutes |
| F_i | Floor of task i, set by serial depth and latency | Rate, minutes |
| r_i | Time compression rate of task i | Rate, per year |
| B_KV | KV cache bytes per token per session | Count, bytes |

## 1. Time to solution and the serial floor

Definition. Time to solution:

T = Q + sum from i = 1 to d of (lambda_i + nu_i) + V

That is: queuing and retrieval, then each dependent step with
its latency and its verification, then final verification. The
steps are serial by definition: step i+1 cannot begin until
step i produces its output.
Status: Definition.

Math result. Lower bound, for any hardware and any parallel
width W:

T >= d times lambda_min + Q + V

where lambda_min = min over i of lambda_i. Proof: each of the
d dependent steps must complete, parallel hardware cannot
overlap them because of the dependency, and each takes at
least lambda_min.
Status: Math result, conditional on the dependency chain being
real, that is, on step i+1 genuinely needing step i output.
If a step can be removed, cached or precomputed, d falls, and
the bound falls with it. The bound is about the chain as
stated, not about a chain that could be redesigned.

Math result. Adding accelerators reduces lambda_i toward
lambda_min, but cannot reduce d. Once lambda_i is near
lambda_min, further width buys nothing in time to solution.
Status: Math result, from the lower bound above.

Worked instance, the paper's, checked live 2026-12-02:
A 50 step agent task at 20 seconds per step.
pycodemath math_eval 50 times 20 = 1000.
science math_eval 50 times 20 = 1000, agrees.
1000 seconds divided by 60 = 50/3, about 16.6667 minutes,
pycodemath math_eval and science math_eval agree. The paper
says 16.7 minutes. Correct.
No amount of memory or power changes the 50. It changes the
20, and only down to the latency floor.

## 2. Amdahl's law, by work, not by step count

Definition. Serial fraction by work:

alpha = W_serial divided by (W_serial + W_parallel)

where W_serial and W_parallel are work amounts in the same
units. Step counts are work amounts only when every step does
equal work. That assumption was not stated in the earlier
formalization. It is stated here, because E12 flagged it.
Status: Definition.

Definition. Speedup from width W:

S(W) = 1 divided by (alpha + (1 - alpha)/W)

Status: Definition, Amdahl's law as usually formalized. The
paper itself notes it states the argument with one figure and
no equations, and the law as usually formalized is a later
rendering. The formula is Amdahl 1967 as later rendered, not
a formula from the paper.

Math result. Speedup ceiling:

S(W) <= 1/alpha for all W, with equality only in the limit
W to infinity. Proof: the denominator alpha + (1 - alpha)/W
tends to alpha as W grows, and is larger than alpha for any
finite W.
Status: Math result.

Worked instance, equal work, checked live 2026-12-02:
d = 50 serial steps, p = 10 parallelizable steps, equal work
per step. alpha = 50/(50+10) = 50/60 = 5/6. S_inf = 1/alpha
= 6/5 = 1.2. pycodemath math_verify: verify 1/(50/60) == 6/5,
VERIFIED symbolic. SymKit limit of S(W) as W to infinity =
6/5, agrees. At W = 1,000,000, pycodemath math_eval gives
S = 1.19999976, just below the ceiling, as expected.

Worked instance, unequal work, checked live 2026-12-02:
Same step counts, but serial steps cost 20 seconds each and
parallel steps cost 5 seconds each. Serial work = 50 times 20
= 1000. Parallel work = 10 times 5 = 50. alpha = 1000/(1000+50)
= 20/21, about 0.95238. S_inf = 21/20 = 1.05. pycodemath
math_eval and science math_eval agree on 1050/1000 = 1.05.
Step counts alone would have said 1.2. The work version says
1.05. The difference is the E12 correction: counting steps
instead of work silently assumes every step costs the same,
which real workloads violate.

Math result. Money buys width, not depth. If d dominates,
S_inf tends to 1: doubling the hardware nearly doubles
nothing.
Status: Math result, from the ceiling above.

## 3. Resource bottlenecks are time bottlenecks, as lower bounds

(a) Memory bandwidth. For a model with M_active bytes read per
token and bandwidth BW:

t_tok >= M_active / BW_max

and throughput <= BW / M_active. This is a lower bound, not
an equality. Equality holds only when the system is fully
bottlenecked on bandwidth. The earlier formalization wrote
it as an equality. The corrected file writes it as a lower
bound. This version follows the corrected file.
Status: Math result, conditional on BW_max being the binding
maximum. If another constraint is slower, it binds instead.

Worked illustration, checked live 2026-12-02, numbers are
illustrations, not from the paper: M_active = 16 GB,
BW = 3 TB/s. pycodemath math_eval 16 times 10^9 divided by
3 times 10^12 = 2/375, about 0.0053333 seconds, 5.33 ms per
token, as a lower bound.

(b) Energy. With power cap P and energy per token E_tok:

t_tok >= E_tok / P_max

and tokens per second <= P / E_tok. Again a lower bound, not
an equality. Energy is the budget. Time is the currency.
Status: Math result, same condition as (a).

Worked illustration, checked live 2026-12-02, numbers are
illustrations, not from the paper: E_tok = 0.5 J, P = 700 W.
pycodemath math_eval 0.5/700 = 0.0007142857 seconds, 0.714 ms
per token, as a lower bound.

(c) Capacity. If context length L exceeds capacity C, the
task requires n_passes = ceil(L/C) serial passes, adding
delta T = (n_passes - 1) times (lambda_pass + nu_pass).
"Not enough memory" shows up as "the solution took too
long". This is the bridge to section 12, the Cache Is the
Wall: the KV cache increases M_active per token, so it is a
time variable as well as a memory variable.
Status: Math result, from the definitions of L, C and serial
passes.

## 4. Test time compute as an exchange rate, E12 fixed

Definition. Accuracy A(T) is increasing in test time compute
T, and cost is c per second. The decision is:

max over T >= 0 of { A(T) - c times T }

Status: Definition.

Math result, corrected, E12. A finite interior optimum T*
with A'(T*) = c exists only if all of these hold: A is
differentiable and strictly concave, the marginal accuracy
starts above cost, A'_+(0) > c, and the marginal accuracy
falls below cost at some finite T, A'(T) < c for some finite
T. Concavity alone does NOT give a finite optimum. The
earlier formalization said "If A is concave, T* is finite".
That was wrong, and is corrected here.

Two failure cases, checked live 2026-12-02:

Case 1, optimum at zero. A(T) = ln(1+T), c = 2. A'(T) =
1/(1+T), so A'(0) = 1, which is below c = 2. Solving
A'(T) = c gives T = -1/2, pycodemath math_eval, which is
not a non negative time. The maximizer is at the boundary,
T* = 0. Spending nothing is best, because the first second
already costs more than it buys.

Case 2, no finite maximizer. A(T) = T - e^{-T}. A''(T) =
-e^{-T} < 0, so A is strictly concave. But A'(T) = 1 + e^{-T},
SymKit diff, checked live, which is above 1 for every T.
With c = 0.5, the marginal accuracy never falls below cost,
so A(T) - cT grows without bound as T grows. There is no
finite maximizer, even though A is concave. Concavity alone
is not enough. The marginal conditions are doing the work.

Math result. When the conditions hold, test time scaling is
a purchase of accuracy with time, at exchange rate A'(T).
Status: Math result, conditional on the conditions above.

Worked optima, checked live 2026-12-02, curves are
illustrations, not fitted to any model:

Example 1: A(T) = 1 - e^{-T}, c = 0.1. A'(T) = e^{-T},
SymKit diff, checked live. A'(0) = 1 > 0.1, and A'(T)
falls below 0.1 at T = ln 10. Solve e^{-T} = 0.1:
pycodemath math_eval gives T = 2.30258509299405, SymKit
solve gives T = 2.30258509299405, agrees. So T* = ln 10,
about 2.30 seconds.

Example 2: A(T) = ln(1+T), c = 0.1. A'(T) = 1/(1+T).
Solve 1/(1+T) = 0.1: pycodemath math_eval gives T = 9.
So T* = 9 seconds.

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
not a result from the paper. The paper's Figure 1 is schematic.

P1, the collapse. Math result, conditional on the curve form:
T_i(t) is decreasing and convex, approaching F_i.
Status: Math result, from the exponential form. The paper's
claim that it falls for easy and hard tasks alike is a claim
about the parameters, not a point forecast.

P1 worked example, checked live 2026-12-02, and it does NOT
fit one fixed rate. The paper's worked example: a hard task
that took 360 minutes in 2020 takes about 240 minutes in
2025, and between 0 and 5 minutes by 2030. Fit a single
exponential with floor 0: T(5) = 360 times e^{-5r} = 240,
so r = -ln(2/3)/5 = 0.0810930216216329 per year, pycodemath
math_eval. Then T(10) = 360 times e^{-10r} = 160 minutes,
pycodemath math_eval and science math_eval agree, 160.0.
The paper says 0 to 5 minutes by 2030. 160 is not 0 to 5.
The rate needed to reach 5 minutes by 2030 is
r = ln(360/5)/10 = 0.427666611901606 per year, pycodemath
math_eval, more than 5 times faster than the 2020 to 2025
rate. With a floor of 5 minutes the numbers barely move:
T(10) is about 160.5 minutes.
Status: Math result, about the example numbers. The worked
example is inconsistent with a single exponential at a fixed
rate. It needs an accelerating rate, a collapse that speeds
up, or it is illustrative, not fitted. The direction of the
claim, times fall, is not refuted by this. The specific
numbers, 360 to 240 to 0 to 5, do not fit the curve form the
formalization uses. This is a finding, not a refutation, and
it is an open item, O6 below. Del must decide: keep the
numbers as an illustration, or refit the curve with an
accelerating rate.

P2, the frontier never ends. For the frontier task,
T_f(t) > F_f for all finite t, and the frontier is redefined
as tasks above the current curve. There is no date at which
the hardest posed problems are cheap.
Status: Open, close to tautological unless "frontier task"
is fixed independently of the curve. The paper concedes the
frontier is redefined upward as each one falls. A recursive
definition cannot fail, so P2 as stated is hard to falsify.
Fixing the frontier task independently, for example by naming
a fixed benchmark set in advance, would make it testable.
That is an open item, O7 below.

P3, the singularity point. Math result, conditional on the
curve forms: if the hard task curve and the frontier curve
are both exponentials with different rates, they cross at
most once, at t* solving T_hard(t*) = T_frontier(t*).
Before t*, ordinary hard work costs serious time. After t*,
it is effectively free and time binds only at the frontier.
The paper's example puts t* around 2030.
Status: Math result, conditional on the exponential forms.
The date 2030 comes from the P1 worked example, which
section 5 above shows does not fit one fixed rate, so the
2030 date inherits that open item.

## 6. The Cache Wall link

Definition. KV cache bytes per token per session:

B_KV = 2 times L times H_kv times d_h times b_bytes

where L is layers, H_kv is KV heads per layer, d_h is head
dimension, b_bytes is bytes per stored element, and the
factor 2 is one key vector plus one value vector per token
per layer.
Status: Definition, from the Cache Is the Wall formalization,
section 12, which is out of scope for this theory except as
a link. The full Cache formalization is a separate theory.

Worked instance, checked live 2026-12-02: Llama 3.1 8B,
L = 32, H_kv = 8, d_h = 128, b = 2 bytes for fp16.
2 times 32 times 8 times 128 times 2 = 131,072 bytes per
token. pycodemath math_eval and science math_eval agree.
Total cache at context l is C(l) = B_KV times l, and the
context ceiling is l_max = (M - W_q - A) divided by
(s times B_KV), where s is concurrent sessions. The cache
grows linearly with context, so it is a time variable as
well as a memory variable: more cache per token means more
bytes read per token, which means more time per token, by
section 3(a).
Status: Math result, from the definitions above and
section 3(a).

## 7. Training, the conceded exception

Reported result. Training is the strongest counterexample
and the exception that clarifies the rule, in the paper's
own words. Training parallelizes unusually well, so frontier
training is what a field looks like when it can buy its way
out of the time bottleneck with width. The thesis is about
inference and agentic work, where serial depth dominates.
Status: Reported result, the paper's own concession, section
7 of the paper. Training time is still the industry's most
complained about constraint, iteration speed governs research
velocity, but the field's response, parallelism, works there
because training is unusually parallelizable.

## 8. What this formalization shows, and what it does not

Definition:
- Time to solution, serial depth, Amdahl fractions by work,
the bandwidth and energy lower bounds, the test time optimum
problem, the exponential curve form, the KV cache formula.
These make the claim checkable. They are not discoveries
about the world.

Math result:
- The serial floor T >= d times lambda_min + Q + V, and
money buys width, not depth.
- The Amdahl ceiling S_inf = 1/alpha, 1.2 for d = 50, p = 10
with equal work, and 1.05 for the same step counts with
unequal work, 20 seconds serial steps against 5 seconds
parallel steps.
- Bandwidth and energy give lower bounds on time per token,
5.33 ms and 0.714 ms in the worked illustrations.
- The finite test time optimum needs the marginal conditions,
not concavity alone. Counterexamples: optimum at zero when
A'(0) <= c, and no finite maximizer when A' never falls
below c, even for strictly concave A.
- Worked optima: T* = ln 10, about 2.30 seconds, for
A(T) = 1 - e^{-T} at c = 0.1, and T* = 9 seconds for
A(T) = ln(1+T) at c = 0.1.
- The P1 worked example does not fit one fixed exponential
rate: 360 to 240 in 5 years predicts 160 minutes in 2030,
not 0 to 5.
- The KV cache for Llama 3.1 8B is 131,072 bytes per token.

Reported result:
- OpenAI o1 scored 74 percent on AIME 2024 against GPT-4o
about 12 to 13 percent, and Snell et al. showed compute
optimal test time scaling can outperform a about 14 times
larger model. Reported in the paper, section 5, not
independently rechecked here.
- IEA Energy and AI 2025: data centre electricity demand
415 TWh in 2024, projected about 945 TWh by 2030. Reported
in the paper, section 1, not independently rechecked here.
- Speculative decoding gives 2 to 3 times acceleration with
identical outputs, Leviathan et al. 2023. Reported in the
paper, section 5, not independently rechecked here.
- Training parallelizes unusually well, the paper's own
concession, section 7.

Open:
- Serial depth d is not measured for real tasks. The lower
bound is only as good as the serial depth estimate.
- lambda_min is hardware dependent. The floor moves with
technology, so "time is a law" is too strong as stated. It
is a law given a latency floor.
- A(T) is task dependent and not generally concave. Real
curves can have thresholds.
- The frontier is defined recursively, so P2 is close to
tautological unless the frontier task is fixed independently.
- The P1 worked example rate inconsistency, O6 below.
- The 2030 singularity date, which inherits O6.
- The paper's closing line, "Time is a law", is a slogan,
not a formula. It is not formalized here.

## 9. Open items, named rows

| # | Open item | What would close it |
|---|---|---|
| O1 | d not measured for real tasks | Measure serial depth on real agent tasks, with dependencies mapped |
| O2 | lambda_min hardware dependent | State the floor per hardware generation, remeasure as hardware changes |
| O3 | A(T) shape unmeasured, concavity assumed | Measure accuracy against test time on real tasks, check for thresholds |
| O4 | Marginal conditions unmeasured | Measure A'(0) and the point where A' falls below c, per task |
| O5 | Frontier defined recursively, P2 near tautology | Fix a frontier benchmark set in advance, independent of the curve |
| O6 | P1 worked example does not fit one fixed rate | Del decides: keep numbers as illustration, or refit with an accelerating rate |
| O7 | Singularity date 2030 inherits O6 | Refit P1, then recompute the crossing t* |
| O8 | o1, Snell, IEA numbers not rechecked | Check them against their primary sources |
| O9 | Lean proof needs Mathlib | Install Mathlib, 1 to 2 GB, then prove the floor and ceiling in Lean |
| O10 | Decay model single exponential unconfirmed | Del confirms the exponential form or changes to another curve form |
| O11 | Worked accuracy curves are illustrations | Del confirms them as illustrations or replaces them with fitted curves |
| O12 | "Time is a law" not formalized | Del states what, if anything, the slogan means as a formula, or drops it |

## 10. Falsifiers, corrected

1. Plateau. A fixed task's T_i(t) stays well above F_i for
a sustained period while capability otherwise advances.
2. Frontier floor. The hardest posed problems become cheap:
T_f(t) reaches F_f in finite time, with no new frontier task
above it, on a frontier set fixed in advance, see O5.
3. Width wins. A workload with large d achieves
S(W) much larger than 1 + p/d, violating Amdahl, which
would mean the serial depth model is wrong. Note the
corrected form: the ceiling is 1/alpha by work, not
1 + p/d by step count, unless steps have equal work.
4. Test time optimum fails. Measured A(T) has no interior
optimum where the formalization predicts one, because
A'(0) <= c or A' never falls below c, on a task where the
conditions were claimed to hold.
5. The P1 collapse fails. A fixed task's time on task does
not fall, or falls and then plateaus well above its floor,
while capability advances.

## 11. Lean check, to do only

Lean LSP MCP, Lean 4.36.0, no Mathlib, project
/home/hatch/lean-test-proj. Live check 2026-12-02:

example (50 * 20 : Nat) = 1000 := rfl: success true,
no diagnostics. This is a calculator check, nothing more.

Plain result: Lean without Mathlib adds no assurance right
now. The floor inequality, the Amdahl ceiling and the
optimum conditions need real number lemmas and the ring
tactic, which need Mathlib. Do not claim a Lean proof of
any result in this file until Mathlib is installed, 1 to 2
GB, and a real proof passes. That is an open item, O9
above, not a finished proof. This section is a to do, kept
in the file so the gap is visible, and dropped from anything
public.

## 12. References, to complete

The paper's reference list, as published, is short and
mostly complete, unlike the Collective Manifestation paper.
List, from the paper text:

- Amdahl, Gene M. Validity of the Single Processor Approach
to Achieving Large Scale Computing Capabilities. AFIPS
Conference Proceedings 30, 1967, pp. 483 to 485. The paper
states the argument with one figure and no equations. The
law as usually formalized is a later rendering.
- IEA. Energy and AI. Paris, April 2025. Numbers quoted in
section 8 above are Reported, not rechecked.
- Kwon et al. Efficient Memory Management for Large Language
Model Serving with PagedAttention. SOSP 2023,
arXiv:2309.06180.
- Leviathan et al. Fast Inference from Transformers via
Speculative Decoding. ICML 2023, arXiv:2211.17192.
- OpenAI. Learning to Reason with LLMs, o1 launch note,
12 September 2024. OpenAI o1 System Card, December 2024.
- Snell et al. Scaling LLM Test-Time Compute Optimally can
be More Effective than Scaling Model Parameters.
arXiv:2408.03314, 2024.

No reference in this file is presented as complete unless it
says Verified above. The o1, Snell and IEA numbers are
Reported, not rechecked, see O8.

## Live check log, 2026-12-02

Gateway 127.0.0.1:8931/mcp, 14 backends, 168 tools.
Gateway was down at the start of this task, no process
running, connection failed. Restarted with
cd ~/workspace/mcp-gateway and .venv/bin/python gateway.py.
Log shows all 14 backends up: scicompmath 12,
scicompquantum 12, science 28, combinatorics 5, float 3,
graph 3, matrix 3, primes 4, truthtable 3, symkit 47,
pycodemath 9, jacobian 2, lean 22, molecular 15.

- pycodemath math_eval 50*20: 1000
- science math_eval 50*20: 1000, agrees
- pycodemath math_eval 1000/60: 50/3, about 16.6666666666667
- science math_eval 1000/60: 16.666666666666668, agrees
- pycodemath math_eval 1/(50/60 + (1-50/60)/1000000):
2000000/1666667, about 1.19999976000005
- pycodemath math_verify verify 1/(50/60) == 6/5: VERIFIED
symbolic, the two sides are identical after automatic
simplification
- SymKit math limit, W to oo, of 1/(50/60+(1-50/60)/W):
6/5, agrees
- pycodemath math_eval limit 1/(50/60+(1-50/60)/W) for W
to infinity: returned 6*infinity/(5*infinity + 1),
unsimplified. Tool limitation, not a disagreement. SymKit
gave 6/5 and math_verify gave VERIFIED for the same
identity.
- pycodemath math_eval solve exp(-T) = 0.1 for T:
2.30258509299405
- SymKit math solve exp(-T)-0.1 for T: 2.30258509299405,
agrees
- SymKit math diff of 1-exp(-T) with respect to T: exp(-T)
- pycodemath math_eval solve 1/(1+T) = 0.1 for T:
9.00000000000000
- pycodemath math_eval solve 1/(1+T) = 2 for T: -1/2,
no non negative solution, optimum at boundary 0
- SymKit math diff of T-exp(-T) with respect to T:
1 + exp(-T), above 1 for every T, so no finite maximizer
at c = 0.5
- pycodemath math_eval -log(2/3)/5: -log(2)/5 + log(3)/5,
about 0.0810930216216329
- pycodemath math_eval 360*exp(-0.08109302162163289*10):
160.0000000000000
- science math_eval 360*exp(-0.0810930216216329*10):
159.99999999999997, agrees
- pycodemath math_eval log(360/5)/10: log(72)/10, about
0.427666611901606
- pycodemath math_eval 1000/(1000+50): 20/21, about
0.952380952380952
- pycodemath math_eval 1050/1000: 21/20, 1.05
- science math_eval 1050/1000: 1.05, agrees
- pycodemath math_eval 2*32*8*128*2: 131072
- science math_eval 2*32*8*128*2: 131072, agrees
- pycodemath math_eval 16*10^9/(3*10^12): 2/375, about
0.00533333333333333 seconds
- pycodemath math_eval 0.5/700: 0.000714285714285714 seconds
- Lean lean_run_code example (50 * 20 : Nat) = 1000 := rfl:
success true, no diagnostics, calculator check only

Tools NOT used: scicomp-neural, molecular analyze_temperature
and compute_rdf, MCP Scientific Calculator in the gateway.
V1 live checks reused where stated, not redone, except the
checks above, which were run live 2026-12-02.
