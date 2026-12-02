# Cross Theory Pass: All Seven Formalizations

DRAFT ONLY. NOT FOR DEPOSIT. NOT VERIFIED AS ORIGINAL.
PROPOSAL ONLY. NO FORMALIZATION FILE WAS EDITED IN THIS PASS.
Del must read this himself and approve it before any formalization file is changed.

Date: 2026-12-02.
Scope: the seven canon drafts, latest version where one exists.
Theory 1 Collective Manifestation, Formalization 02, canon draft v2.
Theory 2 Time Is the Bottleneck, Formalization 03, canon draft v2 for this theory.
Theory 3 AI Revolution, Formalization 02, canon draft v2.
Theory 4 Why It Will Never Be Good Enough, Formalization 02, canon draft v2.
Theory 5 Only Two Infinites, Formalization 02, canon draft v2.
Theory 6 UBI Will Come Eventually, Formalization 02, canon draft v2.
Theory 7 Connected Universes, Formalization 02, canon draft v2, rework of existing.

Also read: the v1 files where a v2 exists, to catch naming drift, and
formulas-all-theories-draft-2026-12-01.md, sections 1 to 16.
That draft has 16 sections. Sections 1 to 12 are the repo formalizations.
Sections 13 to 16 are new proposals, not part of the seven theories:
13 Cosmic Chain Reaction, 14 Time Across Bubbles, One Time Many Clocks,
15 Statement Design Arbitrage, 16 The Devil in the Machine.
This pass does not formalize sections 13 to 16 as theories. It notes
where they touch the seven, in sections 2 and 3 below.

Verdict for this pass: Not verified as one consistent set.
Each theory, read alone, is in the state its last review left it.
Read together, the seven do not yet share one symbol table, one
label set, one numbering scheme, or one theory of time.
That is the work this proposal sets out. Nothing here is adopted
until Del chooses.

## 1. One shared symbol table

### 1.1 The rule

One letter means one thing across all seven files, unless it carries
a theory subscript that says which theory it belongs to.
A bare letter with no subscript must not change meaning between files.
Where a paper needs a quantity that already has a canonical meaning,
it gets a new name, not a reused letter.
Kinds are fixed too. Rate means per unit of time, or per unit of
the stated denominator. Seconds are a time, not a rate. A count is
a count. A set is a set. A probability is a probability.
The v1 and v2 files still call many seconds, counts, and levels
"Rate". That is fixed in the table below, file by file, in section 4.

### 1.2 Canonical meanings proposed

| Symbol | Canonical meaning | Kind | Used by |
|---|---|---|---|
| beta, delta | Loop couplings, in any two front loop | Coefficient | Theories 1 and 3 |
| gamma | Learning coefficient, never a loop coupling | Coefficient | Theory 3 |
| epsilon | Fear coefficient, never a loop coupling | Coefficient | Theory 3 |
| mu with subscript | Damping strength inside a loop matrix, 0 to 1 | Coefficient | Theories 1 and 3 |
| F | Public fear, fear only | Variable, 0 to 1 | Theory 3 |
| L | Public learning | Variable, 0 to 1 | Theory 3 |
| B | Public benefit and dependence on AI | Variable, 0 to 1 | Theory 3 |
| R | Resistance intensity, Theory 3 only | Variable, 0 to 1 | Theory 3 |
| D | Defence intensity, Theory 3 only | Variable, 0 to 1 | Theory 3 |
| G | Genuine findings, defect mass | Defect mass | Theory 4 |
| Phi, phi | Fabricated findings, random variable and realized value | Defect mass | Theory 4 |
| p_fab | Probability a loaded framing produces at least one fabricated finding | Probability | Theory 4 |
| T | Time, wall clock or proper time, stated in each file | Time | Theories 2 and 5 |
| tau | Elapsed proper time only | Time | Theory 5 |
| N | The counting numbers, 0, 1, 2, 3, and on | Set | Theory 5 |
| A_i, A_total | Activity of universe i, and total activity | Level | Theory 7 |
| S_i | Support of universe i | Level | Theory 7 |
| theta | Survival line in Theory 7 only | Threshold | Theory 7 |
| q_chain | Chance the next universe collapses given the previous collapse, idealized model only | Probability | Theory 7 |
| r_adopt | Logistic adoption rate, per year | Rate, per year | Theory 6 |
| a_adopt(t) | Adoption of clones at time t | Share, 0 to 1 | Theory 6 |
| a_scale(t) | Cosmological scale factor at time t | Function | Theory 5 |
| Pop | Population | Count of people | Theory 6 |
| PremP | UBI Premise P, Assumptions 1, 2, and 3 together | Premise | Theory 6 |

Theory subscripts: where beta and delta are used in both Theory 1
and Theory 3, write beta_1, delta_1 in Theory 1 and beta_3, delta_3
in Theory 3 when the two files are quoted together. Inside one file,
bare beta and delta are enough, because the file states its own loop.
The same rule applies to mu, tau, and any other shared letter.

### 1.3 Every clash found, and the proposed rename

Clash 1. gamma and epsilon.
Theory 1 uses gamma, epsilon as the alienation loop couplings.
Theory 3 uses gamma as learning reducing resistance and epsilon
as fear recruiting defence, with beta and delta as the loop couplings.
Theory 3 already proposes this canonical rule, and Theory 1 v2
still uses the old names.
Proposed: Theory 1 renames gamma to beta_1 and epsilon to delta_1.
Theory 3 keeps gamma and epsilon as proposed.
Also apply the one way growth fix to Theory 1 Formalization 01,
listed as follow up O13 in Theory 3 v2. Do not edit that v1 file
until Del approves this pass.

Clash 2. F.
Theory 1: f_t is alien framing at step t.
Theory 2: F_i is the floor of task i.
Theory 3: F_t is public fear.
Theory 4: F_g(a) is total findings, F_n is total findings at round n.
Theory 6: F is fixed cost per period.
Theory 7: F_D(C) is the fall closure, F_{D,i}(C) is one sequential step.
Proposed canonical: F means fear only, Theory 3 keeps F_t.
Theory 1: f_t becomes fr_t.
Theory 2: F_i becomes floor_i.
Theory 4: F_g(a) becomes Tot_g(a), F_n becomes Tot_n.
Theory 6: F becomes FC, fixed cost.
Theory 7: F_D becomes Fall_D, F_{D,i} becomes Step_D,i.
Theory 5 does not use F. No change there.

Clash 3. G.
Theory 3: G is loop gain, beta times delta.
Theory 4: G_g(a) is genuine findings.
Theory 6: G is other government spending.
Proposed canonical: G means genuine findings, Theory 4 keeps G_g(a).
Theory 3: G becomes LG, loop gain.
Theory 6: G becomes Gov, government spending other than UBI.
Theory 2 and Theory 5 do not use G as a standalone symbol. No change.

Clash 4. A.
Theory 1: A is the cultural archive.
Theory 2: A(T) is accuracy as a function of test time.
Theory 5: A(C) is the admitted set.
Theory 7: A_i is activity, A_total is total activity.
Proposed canonical: A with a subscript i, or A_total, means activity,
Theory 7 keeps A_i and A_total.
Theory 1: A becomes Arch.
Theory 2: A(T) becomes Acc(T).
Theory 5: A(C) becomes Adm(C). Theory 5 v2 already renamed the
admitted set from S(C) to A(C) to stop S meaning three things.
This pass proposes one more rename, to Adm(C), so A does not mean
archive, accuracy, admitted set, and activity at once.

Clash 5. B.
Theory 3: B_t is benefit and dependence.
Theory 4: B_g is hidden burden, defect mass deeper than g.
Theory 6: B_layer, B_AI, B_other, B_total are tax revenues.
Theory 2: BW is bandwidth, B_KV is KV cache bytes per token.
Proposed canonical: B means benefit and dependence, Theory 3 keeps B_t.
Theory 4: B_g becomes Hid_g.
Theory 6: B_layer becomes Rev_layer, B_AI becomes Rev_AI,
B_other becomes Rev_other, B_total becomes Rev_total.
Theory 2: BW and B_KV are distinct two letter symbols, not bare B.
Keep them, and state in the Theory 2 symbol table that bare B is
not used there.

Clash 6. C.
Theory 1: C_k is channel k, on or off.
Theory 2: C is capacity in tokens, N_context is context length.
Theory 5: C is the candidate set under examination.
Theory 6: c is marginal cost, C_switch is switching cost,
C_act and C_wait are costs in the delay model.
Theory 7: C is the fallen set, C_n, C_inf, C_0 are fallen sets.
Proposed canonical: C means the candidate set, Theory 5 keeps C.
Theory 1: C_k becomes Ch_k.
Theory 2: C becomes Cap.
Theory 6: c becomes mc, marginal cost. C_switch becomes Switch,
C_act becomes Cost_act, C_wait becomes Cost_wait.
Theory 7: C becomes Fallen, C_n becomes Fallen_n,
C_inf becomes Fallen_inf, C_0 becomes Fallen_0.
Theory 4 does not use C. No change there.

Clash 7. D.
Theory 3: D_t is defence intensity.
Theory 5: D is one candidate domain.
Theory 6: D(p) is demand, D_r is residual demand.
Theory 7: D_i is damage carried by universe i.
Proposed canonical: D means defence intensity, Theory 3 keeps D_t.
Theory 5: D becomes Dom.
Theory 6: D(p) becomes Dem(p), D_r becomes Dem_r.
Theory 7: D_i becomes Dam_i.
Theory 1, Theory 2, and Theory 4 do not use D as a standalone
symbol in this sense. No change there.

Clash 8. S.
Theory 2: S(W) is speedup from width W, S_inf is the speedup ceiling.
Theory 5: S(n) is the successor of n, S(n) equals n plus 1.
Theory 6: s(q) is the share of use cases a clone is good enough for.
Theory 7: S_i is support, s_i is slack, S_i minus theta.
Theory 4: s is defect depth.
Proposed canonical: S means support, Theory 7 keeps S_i.
Theory 2: S(W) becomes Spd(W), S_inf becomes Spd_inf.
Theory 5: S(n) becomes Succ(n).
Theory 6: s(q) becomes shr(q).
Theory 7: s_i becomes slack_i.
Theory 4: s becomes depth, written dep, to avoid colliding with
slack and with the share.
Theory 1 does not use S as a standalone symbol. No change there.

Clash 9. T and t.
Theory 1: T_5 is the Channel 5 training condition, a category.
Theory 2: T is time to solution, T* is optimal test time,
T_i(t) is time on task i at calendar time t.
Theory 5: T is time, a set of moments with a proper time measure.
Theory 6: t0 is the logistic midpoint, t90 is time to 90 percent.
Theory 7: T* is the supremum of times at which some universe stands,
t_end_i is the end time of universe i.
Proposed canonical: T means time. Theory 2 keeps T for time to
solution, Theory 5 keeps T for time.
Theory 1: T_5 becomes Cond_5.
Theory 2: T* becomes T_opt.
Theory 7: T* becomes T_end, with the sup definition kept.
Lowercase t is a step index or a time variable in each file, and
must carry a subscript when quoted across files: t_step in
Theory 3, t_task in Theory 2, t_end_i in Theory 7.
Theory 4 and Theory 6 use lowercase t only as a time argument.
No change there, except Theory 6 keeps t0 and t90 as written.

Clash 10. tau.
Theory 3: tau_1 to tau_4 are thresholds on R_t marking observable rungs.
Theory 5: tau(t) is elapsed proper time.
Theory 6: tau_c, tau_w, tau_s are tax rates on profit, wages, sales.
Theory 7: tau_i is structural tolerance, tau_step is time for one step.
Proposed canonical: tau means elapsed proper time only, Theory 5 keeps tau(t).
Theory 3: tau_1 to tau_4 become rung_1 to rung_4.
Theory 6: tau_c, tau_w, tau_s become tx_c, tx_w, tx_s.
Theory 7: tau_i becomes tol_i, tau_step becomes step_time.
Theory 1, Theory 2, and Theory 4 do not use tau. No change there.

Clash 11. U.
Theory 1: U is leftover random noise.
Theory 2: U is the utility function, converting accuracy into value.
Theory 6: U is UBI per person.
Proposed canonical: U means utility, Theory 2 keeps U.
Theory 1: U becomes Noise.
Theory 6: U becomes ubi, lowercase, UBI per person.
Theory 3, Theory 4, Theory 5, and Theory 7 do not use U. No change.

Clash 12. P and p.
Theory 2: P is power, P_max is maximum power, P_set is the set of
dependency paths.
Theory 3: p_e is the probability on one branch edge of a per country tree.
Theory 4: p is the probability a loaded framing produces at least
one fabricated finding.
Theory 6: p is price, Premise P is political closure.
Proposed canonical: lowercase p means price, Theory 6 keeps p.
Uppercase P is not used bare. Theory 2 keeps P for power, but
writes it as Pow when quoted across files, and P_set becomes Paths.
Theory 3: p_e becomes br_p.
Theory 4: p becomes p_fab.
Theory 6: Premise P becomes PremP.
Theory 1, Theory 5, and Theory 7 do not use P or p in this sense.

Clash 13. R.
Theory 3: R_t is resistance intensity.
Theory 6: R is incumbent revenue, R equals p times D_r.
Theory 2: R_tok is aggregate token throughput.
Proposed canonical: R means resistance intensity, Theory 3 keeps R_t.
Theory 6: R becomes Rev, which is the same rename as Clash 5,
Rev_layer is tax revenue, Rev is incumbent revenue. To keep them
apart, Theory 6 uses Rev_inc for incumbent revenue and Rev_layer,
Rev_AI, Rev_other, Rev_total for tax revenues.
Theory 2: R_tok becomes Thr_tok.
Theory 1, Theory 4, Theory 5, and Theory 7 do not use R. No change.

Clash 14. N.
Theory 2: N_context is context length, N_layers is number of layers.
Theory 5: N is the counting numbers.
Theory 7: N is the number of universes, finite, at least 2.
Proposed canonical: N means the counting numbers, Theory 5 keeps N.
Theory 2: N_context becomes Ctx, N_layers becomes Lyr.
Theory 7: N becomes N_uni.
Theory 1, Theory 3, Theory 4, and Theory 6 do not use N bare.

Clash 15. q.
Theory 6: q is clone quality relative to the original, in 0 to 1.
Theory 7: q is the chance the next universe collapses given the
previous collapse, idealized model only.
Proposed canonical: q with a subscript always. Theory 6 uses q_clone,
Theory 7 uses q_chain. Bare q is not used in either file after
this pass. See section 3.5 for why q_chain itself is in question.

Clash 16. a(t).
Theory 5: a(t) is the cosmological scale factor at time t.
Theory 6: a(t) is adoption of clones at time t.
Theory 1: a_t is adversarial behaviour at step t.
Proposed canonical: a(t) is not used bare. Theory 5 uses a_scale(t),
Theory 6 uses a_adopt(t), Theory 1 uses adv_t.
Theory 2, Theory 3, Theory 4, and Theory 7 do not use a(t).

Clash 17. delta.
Theory 3: delta is a loop coupling, resistance recruiting defence.
Theory 6: delta is a discount factor per period, in 0 to 1.
Proposed canonical: delta means a loop coupling, Theory 3 keeps delta.
Theory 6: delta becomes disc.
Theory 1, Theory 2, Theory 4, Theory 5, and Theory 7 do not use delta.

Clash 18. theta.
Theory 3: theta is how much benefit recruits defence, draft extension.
Theory 7: theta is the single shared survival line, above 0.
Proposed canonical: theta means the survival line, Theory 7 keeps theta.
Theory 3: theta becomes ben, benefit coefficient.
Theory 1, Theory 2, Theory 4, Theory 5, and Theory 6 do not use theta.

Clash 19. r.
Theory 2: r_i is the time compression rate of task i, per year.
Theory 6: r is the logistic adoption rate, per year.
Theory 3: R_t is resistance, capital R, not lowercase r.
Proposed canonical: lowercase r is a rate, with a subscript always.
Theory 2 keeps r_i. Theory 6 uses r_adopt.
Theory 1, Theory 4, Theory 5, and Theory 7 do not use r bare.

Clash 20. d.
Theory 2: d is serial depth, number of dependent steps in one chain.
Theory 5: d(t) is physical separation at time t, d(t) equals a(t) times chi.
Theory 7: no bare d, but D_i is damage, renamed Dam_i in Clash 7.
Proposed canonical: d means serial depth, Theory 2 keeps d.
Theory 5: d(t) becomes dist(t).
Theory 1, Theory 3, Theory 4, and Theory 6 do not use d bare.

Clash 21. K.
Theory 4: K is quota list length in the quota model.
Theory 6: K is total upfront cost of building a clone, K_cap is
the adoption plateau.
Theory 7: E[K] is expected number of completed steps in the q model.
Proposed canonical: K is not used bare. Theory 4 uses K_quota,
Theory 6 uses K_clone and K_cap stays as written, Theory 7 uses
E[Steps] in place of E[K].
Theory 1, Theory 2, Theory 3, and Theory 5 do not use K.

Clash 22. W.
Theory 2: W is parallel width, W_serial and W_parallel are work amounts.
Theory 6: W is the wage bill in the layer.
Proposed canonical: W means parallel width, Theory 2 keeps W.
Theory 6: W becomes Wage.
Theory 1, Theory 3, Theory 4, Theory 5, and Theory 7 do not use W.

Clash 23. Kind column.
Theory 1 and Theory 2 call seconds, counts, sets, and levels "Rate".
Theory 3 v2 fixed this: levels are variables, coefficients are
coefficients, probabilities are probabilities.
Theory 4 v2 fixed it for defect mass. Theory 5, Theory 6, and
Theory 7 v2 use kinds, with some remaining slips.
Proposed: every symbol table is rewritten with the kind set:
Set, Count, Time, Rate, Probability, Coefficient, Threshold,
Function, Predicate, Share, Level, Money, Demand, Density,
Defect mass, Category, State, Matrix, Tree node.
Rate is used only for a quantity per unit of time or per unit
of the stated denominator. Seconds, counts, and levels are never
labelled Rate.

Clash 24. e_a(s) and related density symbols.
Theory 4 uses e_a(s) for defect density, e^(n)(s) for the spectrum
after n rounds. Theory 5 v1 listed e_a(s) but never used it.
Theory 5 v2 removed it. Theory 7 v2 states e_a(s) does not appear there.
Proposed: no change needed, except Theory 4 keeps e_a(s) and the
other files must not list it in their symbol tables. Check each
symbol table for listed but unused symbols before the next draft:
Theory 5 v2 already did this. Theory 7 v2 already did this.
Theory 1, Theory 2, Theory 3, Theory 4, and Theory 6 still need
that check, in section 4.

### 1.4 Symbols that do not clash, and should stay as they are

mu with a subscript is damping in both Theory 1 and Theory 3.
Keep mu, with theory subscripts when quoted together:
mu_1a, mu_1f in Theory 1, mu_r, mu_d in Theory 3.
kappa is used in Theory 1 as a normalized absolute effect index,
kappa_{k,m}, and in the formulas draft section 15 as a
Statement Design threshold, 1 over 20017, layout uncertain.
Those are different theories, not different uses in the seven.
Keep kappa_{k,m} in Theory 1. Do not import the section 15 kappa
into Theory 6. Theory 6 v2 already states it does not appear in
the UBI paper. Keep that note.
sigma is used only in Theory 6, layer share. Keep sigma.
chi is used only in Theory 5, comoving separation. Keep chi.
f is used only in Theory 7, flat support coupling, in 0 to 1,
strictly above 0. Keep f, and keep the note that it is a coupling
coefficient, not a conserved share.
w_ij is used only in Theory 7, neighbour weight. Keep w_ij.
J and J_damped are used only in Theory 3, loop matrices. Keep them.

## 2. The time premise, theories 2, 5, and 7

### 2.1 The three uses, as written now

Theory 2, Time Is the Bottleneck.
Time is time to solution, wall clock from problem presentation
to verified solution. T equals Q plus the sum over d steps of
lambda_i plus nu_i, plus V. The bound is T at least Q plus V
plus d times lambda_floor(H). Time here is operational: elapsed
time on a clock, for a task, on stated hardware. It does not
assert that cosmic time is unbounded, and it does not assert
that time is change. It presupposes a clock that can measure
elapsed time. Its 2030 numbers are labelled illustrative, not
a forecast, in v2. Its P1 rate, r about 0.0811 per year, predicts
160 minutes in 2030, not 0 to 5 minutes. That mismatch is kept
in the file. Theory 2 is the least metaphysical of the three.
It can live under either a Newton or a Mach premise, so long
as elapsed task time is measurable. That neutrality is worth
keeping visible, because it means Theory 2 does not, by itself,
force a choice between Newton and Mach. It only forces a choice
if its calendar time, the years in P1 and P3, is read as the
same cosmic time Theory 5 and Theory 7 argue about. That reading
is not stated in Theory 2 v2. It needs to be stated, one way
or the other, in the next draft.

Theory 5, Only Two Infinites.
Time is Newton's absolute duration. Definition 5 in v2: time is
a set of moments with a proper time measure tau, and End(T)
means End_dur(T), future elapsed proper time is unbounded.
For every M above 0 there is a t in T with tau(t) minus tau(t0)
above M. Obs(T) holds under Newton: duration persists whether
motions are swift, slow, or none at all. Clocks measure time,
they do not manufacture it. Obs(T) fails under Leibniz: time
is an order of successions, instants without the things in them
are nothing at all. The paper takes Newton's side openly, as a
commitment, not a measurement. Barbour, Bousso, relativity fusion,
and Lewis are Open. Assumption 1 in v2 is mathematical realism.
I_N equals 1 is adopted under that assumption. The thesis is
the set Adm(C) equals {N, T}, not only the size 2.

Theory 7, Connected Universes.
Time is Mach's time is change. Assumption 2 in v2: time exists
at t if and only if some change occurs at t. A_i(t) equals 0
exactly when no change is occurring in universe i. A_total
equals 0 means no change remains. Then, by Assumption 2, no time.
The terminal claim is conditional on Assumption 2. The paper's
further claim, that time, space, energy, and numbers end at the
same point because they are properties of the marbles, does not
come out of the sum A_total equals 0. It rests on section 8 of
the paper. Theory 7 v2 also adds Argument 13: T*, t_end_i, and
step_time all assume one time axis shared by all universes, but
the theory's own step arithmetic says it adopts no meta time,
and the paper criticizes a single meta cosmic time in
Alonso-Serrano. So the variables the contradiction is stated in
are variables this theory says it does not have.

### 2.2 The contradiction, stated once, in one place

CU: when the last universe falls, no change remains, and time ends.
TT: future elapsed proper time is unbounded, End_dur(T).
Under the duration reading, CU implies not TT. That is real.
Under the old no maximal element reading alone, it was not airtight:
time ending by approaching T* without including it has no maximal
element. Theory 5 v2 and Theory 7 v2 both restate it with duration,
and both quote Del's own v3 note in full. The CU paper itself never
mentions Only Two Infinites. The contradiction is on the record in
one direction only, in Theory 5 v3.
Falsifier 3 in Theory 5 v2 now says "time is bounded", not
"has a final moment". Bousso's cutoff is not obviously a last moment.

The real source of the clash, Theory 7 v2 Argument 13, is not the
clock. It is the theory of time each paper adopts. CU adopts Mach.
TT adopts Newton. Those are two different theories of what time is.
CU already avoids a numbers clash by restricting its claim to
counted numbers inside universes, not abstract numbers. The same
carve out for time, time as counted change, ending after N steps,
is the repair, and it is really R1 or R3, not a new repair.
The cleanest statement, from Theory 7 v2, is that the two papers
need one theory of time.

### 2.3 Repairs R1 to R5, with costs

R1, local time. CU's "time ends" is the time of the multiverse's
contents, not a global parameter. TT is about the global parameter.
Both can be true. Cost: CU loses its strongest sentence,
"absolute nothing" must be weakened. Theory 5 v2 and Theory 7 v2
agree on this cost.

R2, conditional cascade. CU describes what happens if a first
collapse occurs. TT describes the actual universe. If no collapse
occurs, no contradiction. Prior work judged R2 the cleanest,
because CU is already trigger agnostic and requires a first collapse.
Cost, now stated plainly in both v2 files, and not stated in v1:
if CU becomes "if a first collapse occurs, time ends", combined
with "time never ends" you get "no first collapse occurs".
Connected Universes then says nothing about our universe.
R2 is not free. It costs that theory its content about the
actual world. Del must weigh that cost against the cleanliness.

R3, emergent time. If time is emergent from change, CU's ending
is the end of the emergent temporal order, not a final moment in
a prior time. TT's subject is then different. Cost: TT's time
and CU's time are no longer the same thing, and both papers would
need to say which time they mean. This is close to R1, and to
the carve out in section 2.2 above. Del should say whether R1
and R3 are two names for one repair, or two different repairs.

R4, withdraw one. One paper drops its unrestricted claim. Either
TT restricts its claim to the actual universe's future, or CU
restricts its claim to the multiverse's contents. Cost: one of
the two theories gives up a sentence it currently states without
qualification. This is the most honest repair, and the most
expensive in wording.

R5, finite or bounded ends, new in Theory 5 v2. CU needs finitely
many universes, or bounded end times, for a last end to exist at all.
If there are infinitely many universes with unbounded end times,
there is no last end, and the cascade never finishes in the sense
CU needs. Cost: R5 restricts CU to a finite multiverse or a bounded
end time set, and that clashes with the eternal inflation section
of Theory 5, in which pocket universes are produced without end.
Del would have to say which picture of the multiverse he is using
in each paper. Theory 7 v2 adds: inside Theory 7, with N finite,
cases 2 and 3 of the End Variable are vacuous. There are finitely
many end times, so a maximum exists and T* is simply the last fall.
Cases 2 and 3 need infinitely many universes, which is exactly
Theory 7 Falsifier 4. So R5 and the sup, not max, choice only
matter for Theory 5's possibly infinite multiverse. Do not present
R5 as a live choice inside Theory 7 alone.

### 2.4 The End Variable, and One Time Many Clocks

End Variable, Del's own objection, 2026-11-30: if all universes
end, there is no more time and no species to make time, and the
same for numbers. Three cases, Theory 5 v2 and Theory 7 v2:
1. A finite maximum exists and is attained by an actual last ending.
2. End times approach a finite supremum without any last ending.
Example t_end_i equals 1 minus 1 over i, sup 1.
3. End times are unbounded, no finite last ending exists.
Example t_end_i equals i.
T_last exists only in case 1. The question in case 1 is: does T
continue after T_last with no clocks reading it, or does T end
at T_last. That is the same fork as the CU contradiction, seen
from the other side: Newton's empty time survives the last change,
Leibniz's relational time does not. Theory 7 v2 states this fork
plainly. It is not settled in either file.

One Time, Many Clocks, formulas draft section 14, unconfirmed.
Draft wording: one infinite time, each bubble one finite clock.
One Time condition: for any two bubbles i and j, and any times
t1 in bubble i and t2 in bubble j, the statement t1 is before t2
is either true or false on T, not undefined. If each bubble had
its own unrelated time, "at once" across bubbles would have no
meaning, and "one at a time" in the Chain Reaction would need a
local order only, step by step, not a shared now.
Status: broad "each bubble has its own time" is Not verified as
original, already in the record, Mersini Houghton, Upadhyay 2025,
Guth and Carroll. The sharper "One Time, Many Clocks" combined
form was not found, but not found is not proof it is new.
Del has not confirmed the wording. This pass does not confirm it
for him. Note the tension: One Time, Many Clocks assumes one
global T, which is exactly the shared time axis Theory 7 says
it does not have. If Del adopts One Time, Many Clocks, Theory 7
must state that its "no meta time" is a statement about the
support model, not about the global T used for ordering falls.
If he rejects it, the Chain Reaction needs a local order only,
and the phrase "one at a time" must be defined without a shared now.

Cosmic Chain Reaction, formulas draft section 13, and Theory 7 v2
section 7. Del's confirmed formal wording is quoted in Theory 7 v2:
"Two universes merge. They collapse. Time ends for those universes.
The collapse spreads to the next universe, like a telephone game.
That universe collapses, but in its own way. The collapse spreads
to the next. It continues, one at a time, until all universes
collapse. Time ends when the last universe collapses, because no
change remains." In q language, that wording is q_chain equals 1.
See section 3.5 for why q_chain itself is in question.

### 2.5 Proposed single time premise, options for Del to choose

Do not adopt any of these until Del chooses. Each option lists
what changes, and what it costs. Theory 2 is listed in each option
because its calendar time must be stated as the same time or a
different time, even though its task time is neutral.

Option A. Newton absolute for all.
Time is absolute duration, unbounded in Theory 5, measurable by
clocks in Theory 2, and, in Theory 7, time as counted change inside
universes, ending after N steps, while absolute time continues
empty after the last fall.
What changes: Theory 7 rewrites Assumption 2 as a local claim,
not a global claim. "Time ends" in CU becomes "counted change
ends in the multiverse". The phrase "absolute nothing" is weakened.
Theory 5 keeps TT unchanged. Theory 2 states its wall clock is
Newtonian elapsed time, which it already presupposes.
Cost: CU loses its strongest sentence. The End Variable answer
becomes: time keeps going empty after T_last. Del's later
sharpening, time keeps going even if the world ends, fits here,
but it is unconfirmed and is not adopted by this option alone.
This is R1, with the Newton premise stated as the collection premise.

Option B. Mach change time for all.
Time is change. Time exists exactly where change exists, and ends
when change ends. Theory 7 keeps Assumption 2 unchanged.
Theory 5 rewrites TT as change unbounded: for every M there is
later change, not later empty duration. Its de Sitter model result
must be rewritten, because de Sitter with no events has no time
under Mach, and Theory 5 v2 already notes the classical
idealization and the quantum thermal temperature hedge.
Theory 2 rewrites time to solution as change to solution, which
is awkward: a task with no change in progress has no elapsed time
in the model, even though a wall clock is running. That is a real
cost, and Theory 2 would need a stated bridge from wall clock
readings to change counts.
Cost: Theory 5 gives up Newton's absolute duration, its second
infinity becomes "change never ends", not "time never ends".
The End Variable answer becomes: time ends at T_last.
This is R3, with the Mach premise stated as the collection premise.

Option C. Keep both, with explicit carve outs, and a note they are
not one consistent set.
Theory 5 keeps Newton. Theory 7 keeps Mach. Each file states,
in its contradiction section, that the other paper uses a different
theory of time, and that the two papers are not deposited as a
consistent set until Del chooses A or B. Theory 2 states its task
time is neutral and does not settle the cosmic question.
Cost: no paper changes its premise, but the collection cannot be
presented as one consistent body of work. That is the current
state, stated honestly. This option is the default if Del chooses
nothing else. It is not a settlement. It is a labelled pause.

Option D. Other, Del states it.
For example: a third theory of time, such as Barbour's timeless
configurations, or a stated split between cosmic time and local
time with a bridge rule Del writes himself. If Del chooses D,
the next draft must state the bridge rule in one paragraph that
a reader can check: which time each theory uses, how a fall in
one bubble is ordered against a fall in another, and whether
empty time after the last change exists or not. No bridge rule,
no settlement.

Recommendation in this proposal, not a decision: Option A is the
least disruptive to Theory 2 and Theory 5, and it matches the
carve out Theory 7 already uses for numbers. Option B is the
least disruptive to Theory 7, and the most disruptive to Theory 2
and Theory 5. Option C is honest and costs nothing in wording,
but it leaves the collection inconsistent. Del chooses.

## 3. Other cross theory inconsistencies found

### 3.1 Numbering scheme

Title number means draft version in Theory 4 v2, Theory 5 v2,
Theory 6 v2, and Theory 7 v2. Theory number is given separately,
for example "Theory 4 of 7, v2".
Theory 2 is the outlier. Its first draft is titled
"Formalization 02" and its second draft "Formalization 03",
with the second draft headed "canon draft v1".
Under the scheme used in the other five files, those two files
should be retitled Formalization 01 and Formalization 02.
Theory 1 v2 and Theory 3 v2 do not state the scheme in their
headers as plainly as Theory 4 to Theory 7 do. Theory 1 v2
says "Formalization 02" and "CANON DRAFT v2" without a theory
number in the title. Theory 3 v2 does the same.
Proposed: adopt title number equals draft version everywhere.
Retitle Theory 2 files to Formalization 01 and Formalization 02.
Add "(Theory N of 7, vM)" to the title line of every file,
including Theory 1 and Theory 3. Do not delete or overwrite
any v1 file. Retitling means a new file name for the next draft,
with the old file kept, or a stated alias in the header.
Del must confirm the retitling before any file is renamed.

### 3.2 Lean sections

Inconsistent, and the inconsistency is visible to a reader.
Theory 1 v2: Lean section kept as a to do, section 9, no assurance.
Theory 2 v2, Formalization 03: Lean section kept as a to do,
section 11, no assurance. Its v1 file, Formalization 02, has the
same section.
Theory 3 v2: Lean section dropped entirely, as Claude asked.
Theory 4 v2: Lean section dropped entirely, as the reviews asked.
Theory 5 v2: No Lean section, listed as a to do in Open O14 only.
Theory 6 v2: No Lean section, listed as a to do in Open O13 only.
Theory 7 v2: No Lean section, listed as a to do in Open O13 only.
Proposed: adopt one rule for all seven. Either every file has a
short "Lean check, to do only" section with the same wording,
or no file has a Lean section and every file lists Lean as an
Open item with the same wording. The second option matches the
majority, five of seven files already drop the section, and the
reviews for Theory 3 and Theory 4 asked for it to be dropped
because a calculator check is not a proof. Del must choose.
Until he does, do not add Lean sections back to Theory 3 to
Theory 7, and do not remove them from Theory 1 and Theory 2.
Mathlib is not installed in any case. No Lean proof is claimed
in any file. That part is consistent, and must stay consistent.

### 3.3 Label usage

Four labels are shared in wording, with drift in practice.
Definition, Math result, Reported result, Open are used in all seven.
Theory 1, Theory 2, and Theory 3 use exactly those four, and state
"Exactly four labels, no others."
Theory 4 adds a fifth label, Own data, for Del's apple pilot.
That addition is justified, because Own data is not another paper's
finding and not a Math result. It should be adopted across the
collection, or Theory 4 should be the only file that uses it and
say so. Proposed: adopt Own data as a fifth label for all seven,
defined as Del's own data, his own measurements, not another
paper's findings and not a Math result.
Theory 5, Theory 6, and Theory 7 add Assumption, Argument, and
Model result. Theory 7 v2 removed Model result as unused.
Theory 5 uses Argument 12 times and Model result 4 times.
Theory 6 uses Argument 23 times and Model result 7 times.
Theory 7 uses Argument 20 times and no Model result label.
Theory 1, Theory 2, and Theory 3 use Argument 0 times and
Model result 0 times, even though they contain arguments and
model conditional results that Theory 5 to Theory 7 would label
Argument or Model result. For example, Theory 2 section 5 on
2030 is labelled illustrative, not a forecast, and Theory 3
section 8 on the tree is interpretation, not Math result.
Proposed: adopt one label set for all seven:
Definition, Assumption, Math result, Argument, Model result,
Reported result, Own data, Open.
Definitions: Definition is true by how terms are set up.
Assumption is a position adopted, not proved.
Math result follows from stated definitions and assumptions
by the steps shown.
Argument is reasoning that is not a mathematical proof.
Model result is a conditional consequence of a stated physical
or economic model.
Reported result comes from another paper or study, as cited
in Del's paper, and was not independently rechecked here.
Own data is Del's own data.
Open means the question is not settled by this file.
Nothing is labelled Proved for a definition.
This relabelling is mechanical in most places, but it changes
the status line of many sections in Theory 1, Theory 2, and
Theory 3. Do it as a separate pass, after the symbol table,
so a label change does not hide a content change.

### 3.4 UBI Premise P, still open

Theory 6 v2 states Premise P as three assumptions, not one:
Assumption 1 distribution objective, Assumption 2 instrument
closure, Assumption 3 funding clause, UBI paid from the still
taxable AI, compute, and energy layer, B_AI, renamed Rev_AI
in section 1. Del still needs to state Premise P in his own
words, confirm or change the form, and say which states it
applies to. Until he does, the headline "UBI will come
eventually" is conditional on an unstated premise.
Cross theory note: Premise P is the only premise in the seven
that is named with a single letter P, which also means power,
price, and probability elsewhere. The rename to PremP in
section 1 fixes the clash. The content of Premise P is not
changed by this pass. Do not import Premise P into any other
theory. Theory 2, Theory 3, and Theory 7 also have political
or institutional premises, but they are not Premise P.

### 3.5 Cosmic Chain Reaction, q choice, still open

Theory 7 v2 section 7 rewrites q. The cascade is deterministic
given its structure, and the group condition is one structural
property, so the steps are perfectly correlated, not independent
coin flips. The probability of total collapse is then roughly
the chance the condition holds, and it does not decay with N.
The "sharp point", q equals 0.99, N equals 100, gives only
37 percent, is an artifact of assuming independence.
Falsifier 7 is retired in Theory 7 v2.
Expected completed steps are corrected to E[Steps] equals
q_chain times (1 minus q_chain to the N minus 1) divided by
(1 minus q_chain), which is 62.4 for q_chain equals 0.99 and
N equals 100, not more than 99.
Del still needs to choose: keep q_chain as an idealized single
successor model only, with the independence assumption rejected,
or drop q_chain entirely and state the chain only in terms of
whether GC_D holds. The formulas draft section 13 still contains
the old expected steps sentence, "longer if q is less than 1,
infinite in expectation if the chain can stall", which Theory 7
v2 corrects. That draft section must be updated to match
Theory 7 v2, or marked superseded by Theory 7 v2, before any
deposit. Do not quote the old sentence as a result.
The Chain Reaction draft itself, 1,452 words, Del has not read
it, not approved it, not verified as original. The chain
mechanism is already published, Chain Inflation 2005, vacuum
decay as a chain reaction, Unwinding Inflation cascade. No paper
was found using it as a multiverse wide sequential end of all
bubbles ending time itself. Not found is not proof of originality.

### 3.6 Other open items that cross theories

Theory 1, follow up O13: the one way growth fix from Theory 3
applies to Theory 1 Formalization 01 as well. It is not applied
there yet. Apply it in the next Theory 1 draft, after Del approves
this pass, and rename gamma and epsilon there at the same time.

Theory 1 and Theory 3 loops: the same loop shape, with different
names on the couplings, in Theory 3's own words. After the rename
in section 1, both use beta and delta, with theory subscripts.
The damped stability condition is the same shape in both:
beta times delta less than mu_r times mu_d for a positive product,
in Theory 3, and gamma times epsilon less than mu_a times mu_f
in Theory 1 v2, which becomes beta_1 times delta_1 less than
mu_1a times mu_1f after the rename. The negative product condition
in Theory 3 v2, absolute value of beta times delta less than
mu_r plus mu_d minus mu_r times mu_d, should be checked for
Theory 1 as well, and stated there or marked as not yet checked.
Do not assume it carries over without a check.

Theory 2 and Theory 6, time scales: Theory 2 P1 uses a rate of
about 0.0811 per year and predicts 160 minutes in 2030, not 0 to
5 minutes. Theory 6 uses a logistic rate r_adopt equals 1 over 75
per year, t90 equals 164.79 years, 10 percent to 90 percent takes
329.6 years. Those are different rates for different things,
task time compression versus clone adoption, and they must not
be quoted as one rate. Theory 6 v2 already separates
a_software(t) from a_population(t). Keep that separation.

Theory 4 and Theory 6, "verdict, not a property" versus "standing
pass": Theory 4 defines a standing pass as F equals 0 at every
later capability, which means hidden burden is zero, and notes
the tension with "a verdict, not a property" as Open O11, with
three ways out. Theory 6 defines a standing pass in a different
sense, a budget that still balances. Those are different
definitions with the same name. After the rename in section 1,
Theory 4 keeps "standing pass" for findings, and Theory 6 must
not use "standing pass" for a budget. Use "budget still balances"
in Theory 6.

Theory 5 and Theory 7, appendix additions: the fall operator,
Lemmas 1 to 3, Theorems 4, 5, and 8, Corollary 5.1, predicates
End, Obs, Irr, and tau_i for tolerance are appendix additions
in the repo files, not symbols in the papers themselves.
Theory 5 v2 and Theory 7 v2 both label them as such, and both
state that no lemma is listed that is not actually in the file.
Theory 1 to Theory 4 and Theory 6 do not have an equivalent
appendix additions note in the same form. Proposed: add one
short note to each file, stating which symbols are repo additions
and which are in the paper itself, in the same wording.

Theory 6, kappa and naming: kappa, 1 over 20017, does not appear
in the UBI paper. Theory 6 v2 moves it to the changelog, section 9.
Keep it there. Do not import it into Theory 6 results.
PhotoCraft versus ArtCraft naming is unresolved in the UBI paper
itself, section 3 says PhotoCraft, section 5 says "the ArtCraft
case", Barchart reference says ArtCraft. Flag it in Theory 6,
do not settle it here.

Formulas draft sections 15 and 16: Statement Design Arbitrage
and The Devil in the Machine are new papers, not part of the
seven theories. They are not formalized in the seven files.
Do not import their formulas into Theory 6 or any other theory
without a separate formalization. The kappa threshold belongs
to section 15, not to Theory 6.

## 4. Application plan, if Del approves

No file is edited in this pass. If Del approves this proposal,
in whole or in part, the application order is:

Step 1. Del chooses a time premise, Option A, B, C, or D, in
section 2.5, and chooses a Lean rule, section 3.2, and a label
set, section 3.3. Those three choices gate everything else.
Do not start symbol renames until the time premise is chosen,
because Option B would rewrite Theory 5 and Theory 2 in ways
that change which symbols are used for time.

Step 2. Symbol table, section 1. Apply renames file by file,
in theory order, 1 to 7, one file at a time, with a live check
after each file that no renamed symbol is left unrenamed in
that file. Use grep for each old symbol before and after.
Theory 1 first, because its gamma and epsilon rename is the
largest, and its one way growth fix, O13, is applied at the
same time. Then Theory 2, Theory 3, Theory 4, Theory 5,
Theory 6, Theory 7. Each file gets a new draft version, v3
for Theories 1, 3, 4, 5, 6, and 7, and v3 for Theory 2 under
the retitling in Step 4, which is Formalization 04 under its
current numbering. State the new numbering plainly in each
header to avoid confusion.

Step 3. Label set, section 3.3. Relabel sections in Theory 1,
Theory 2, and Theory 3 to the eight label set, and add Own data
where it applies. Theory 5, Theory 6, and Theory 7 already use
most of the set. Check each "Math result" in those three files
against the definition: if it is reasoning, not a proof, relabel
it Argument. If it is a conditional consequence of a model,
relabel it Model result. Do this as a separate commit per file,
so a label change does not hide a content change.

Step 4. Numbering, section 3.1. Retitle Theory 2 files to
Formalization 01 and Formalization 02. Add "(Theory N of 7, vM)"
to every title line. Keep old files on disk. Do not overwrite
any v1 or v2 file.

Step 5. Lean rule, section 3.2. Apply the chosen rule to all
seven files in their next drafts. If the rule is "no Lean section",
remove the Lean sections from Theory 1 and Theory 2 v3 drafts,
and keep Lean as an Open item in all seven. If the rule is
"short to do section everywhere", add that section to Theory 3
to Theory 7 v3 drafts, with the same wording, no assurance claimed.

Step 6. Time premise, section 2.5. Rewrite the contradiction
sections in Theory 5 and Theory 7 to match the chosen option.
If Option A, rewrite Theory 7 Assumption 2 as a local claim and
weaken "absolute nothing". If Option B, rewrite Theory 5 TT as
change unbounded and rewrite its de Sitter model result.
If Option C, add the explicit carve out note to both files and
state they are not one consistent set. If Option D, write the
bridge rule Del states, in one paragraph, in both files.
Theory 2 adds one paragraph stating whether its calendar time
is the same cosmic time or a separate task time.

Step 7. Cross theory open items, section 3.6. Apply the Theory 1
one way fix, check the negative product condition for Theory 1,
rename "standing pass" in Theory 6, add the appendix additions
note to Theory 1 to Theory 4 and Theory 6, and update formulas
draft section 13 to match Theory 7 v2 on expected steps, or mark
it superseded. Do not deposit the formulas draft until that
update is done.

Step 8. Re verification. After all seven v3 drafts exist, run
one live check pass over the reused numbers in section 5 below,
and one grep pass over the old symbols in section 1, to confirm
no old symbol survives in any file. Then send the seven v3 drafts
to Del for a read, one by one, in theory order, with the same
rule as before: do not move to the next theory until Del says
the current one is completely done.

Estimated scope, for Del to weigh: symbol renames touch every
file, roughly 20 clashes, with Theory 7 the largest file at
16,723 words and Theory 6 next at 11,607 words. Label relabelling
touches Theory 1, Theory 2, and Theory 3 most. Time premise
rewriting touches Theory 5 and Theory 7 most, and Theory 2 least.
No new mathematics is proposed in this pass, except the renames
and the relabelling. No paper is deposited in this pass.

## 5. Live checks, reused numbers

Checked 2026-12-02, gateway 127.0.0.1:8931/mcp, live, with
Science MCP and pycodemath, plus local arithmetic as a third check.

t90, Theory 6: log(9) times 75 equals 164.79184330021647.
Science math_eval gave that value. Pycodemath math_eval gave
164.791843300216, same to 15 digits. Local arithmetic gave
164.79184330021647. Agree.

10 percent to 90 percent, Theory 6: 2 times log(9) times 75
equals 329.58368660043294. Local arithmetic. Theory 6 v2 states
329.6 years. Agree.

q to the 99th, Theory 7: 0.99 to the 99th equals
0.36972963764972644. Science math_eval gave that value.
Local arithmetic gave the same. Agree. This is the arithmetic
of the idealized model only. It is not a property of the
support model, Theory 7 v2 section 7.

Expected completed steps, Theory 7: E[Steps] equals
0.99 times (1 minus 0.99 to the 99th) divided by (1 minus 0.99)
equals 62.3967658726770. Pycodemath math_eval gave
62.3967658726770. Local arithmetic gave 62.39676587267702.
Agree. Theory 7 v2 states 62.4. Agree.

Counting floor, reused from the Sentient Universe counting
argument, not from Theory 7: 1 minus (1 minus 1 over 100) to
the 99th equals 0.6302703623502736. Science math_eval gave
that value. Local arithmetic gave the same. Agree as arithmetic.
Theory 7 v2 removed these counting numbers from its live log
and open items, because they belong to another theory. Do not
quote them as Theory 7 results.

No other cross theory number was re-derived in this pass.
Each theory's own live check log stands in its own file.
This pass does not re-verify each theory's arithmetic.

## 6. Decisions Del needs to make

Del must read this file himself and approve it, in whole or in
part, before any formalization file is edited. The decisions,
in order:

1. Shared symbol table, section 1. Approve the canonical meanings
and the renames, or change any rename. In particular, confirm
Theory 1 gamma and epsilon become beta_1 and delta_1, and
Theory 5 A(C) becomes Adm(C).
2. Time premise, section 2.5. Choose Option A, Newton absolute
for all, Option B, Mach change time for all, Option C, keep both
with explicit carve outs and a note they are not one consistent
set, or Option D, another premise Del states himself.
3. Repairs R1 to R5, section 2.3. Choose one, or state a sixth.
R2 cost is stated plainly: conditional CU yields no first collapse,
so CU says nothing about our universe. R5 matters only for
Theory 5's possibly infinite multiverse, not inside Theory 7 alone.
4. End Variable, section 2.4. Answer the case 1 question: does
time continue after T_last with no clocks reading it, or does
time end at T_last. Also confirm or change the One Time, Many
Clocks wording, and state whether Theory 7's "no meta time"
is about the support model only.
5. q_chain, section 3.5. Keep q_chain as an idealized single
successor model only, with independence rejected, or drop it
entirely and state the chain only in terms of whether GC_D holds.
6. Lean rule, section 3.2. Choose "no Lean section, Open item only"
or "short to do section everywhere, same wording, no assurance".
7. Label set, section 3.3. Approve the eight label set, or keep
the four label set in Theory 1 to Theory 3 and the larger set
in Theory 5 to Theory 7.
8. Numbering, section 3.1. Approve title number equals draft
version everywhere, and retitling Theory 2 files to
Formalization 01 and Formalization 02.
9. UBI Premise P, section 3.4. State Premise P in Del's own words,
confirm or change Assumptions 1, 2, and 3, and say which states
it applies to.
10. Application plan, section 4. Approve the order, or change it.
In particular, confirm that no file is edited until all ten
decisions above are answered, or say which parts can start now.

No file was edited in this pass. No file will be edited until
Del approves this proposal.
