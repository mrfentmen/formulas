import Mathlib

/- Del's Theory of the AI Revolution: Lean proofs of the math results
   in Formalization 03 (canon-fixed, 2026-12-02).
   These prove derivations from the stated assumptions, not world truth.
   EXCLUSION: the tax/licence/employment clause associated with this
   theory is assistant-added and unconfirmed by del in his own words.
   It is excluded entirely from this file; nothing below formalizes it.
   Open items named in the formalization and not proved here:
   O1 beta and delta unmeasured; O2 alpha, gamma, epsilon, theta,
   F_t, L_t, B_t unmeasured; O3 mu_R and mu_D unmeasured;
   O4 branch probabilities for B and C have no numbers;
   O5 fork downfall vs renaissance not modelled;
   O6 top rung absorbing rule unstated; O7 P4 counting rule unstated;
   O11 discrete time unconfirmed; O15 thresholds tau_1 to tau_4
   unmeasured; O16 interaction terms size vs new recruitment unsettled.
   Predictions P1-P5 are dated and untested; no proof here touches them. -/

/-- Section 3: no interior fixed point in the old undamped model.
    delta * r + epsilon * F = 0 with delta, epsilon > 0 and
    r, F ≥ 0 forces r = 0 and F = 0, the empty corner. -/
theorem air_no_interior_fixed_point (delta epsilon r F : ℝ)
    (hd : 0 < delta) (he : 0 < epsilon)
    (hr : 0 ≤ r) (hF : 0 ≤ F)
    (h : delta * r + epsilon * F = 0) :
    r = 0 ∧ F = 0 := by
  have h1 : 0 ≤ delta * r := mul_nonneg hd.le hr
  have h2 : 0 ≤ epsilon * F := mul_nonneg he.le hF
  have hr0 : delta * r = 0 := by linarith
  have hF0 : epsilon * F = 0 := by linarith
  constructor
  · exact (mul_eq_zero.mp hr0).resolve_left (ne_of_gt hd)
  · exact (mul_eq_zero.mp hF0).resolve_left (ne_of_gt he)

/-- Section 3: fear alone, no loop. alpha F = 0.1 and epsilon F = 0.15
    per step; after 5 steps r has risen 0.5 and d has risen 0.75. -/
theorem air_fear_alone :
    5 * (0.1 : ℝ) = 0.5 ∧ 5 * (0.15 : ℝ) = 0.75 := by norm_num

/-- Section 4 headline: steady state formula. With denominator
    mu_R * mu_D - beta * delta ≠ 0, the stated x* solves
    x = J_damped x + u componentwise. Multiplier
    1 / (mu_R mu_D - beta delta) blows up as gain nears damping. -/
theorem air_steady_state (muR muD beta delta uR uD : ℝ)
    (hden : muR * muD - beta * delta ≠ 0) :
    let xR := (muD * uR + beta * uD) / (muR * muD - beta * delta)
    let xD := (delta * uR + muR * uD) / (muR * muD - beta * delta)
    xR = (1 - muR) * xR + beta * xD + uR ∧
    xD = delta * xR + (1 - muD) * xD + uD := by
  simp only []
  constructor <;> field_simp <;> ring

/-- Steady state worked example: mu 0.3, 0.3, beta delta product 0.04,
    denominator 0.05, multiplier 20, steady state (1.2, 1.3)
    before clipping, inputs u = (0.1, 0.15), beta = delta = 0.2. -/
theorem air_steady_example :
    (0.3 : ℝ) * 0.3 - 0.04 = 0.05 ∧
    1 / ((0.3 : ℝ) * 0.3 - 0.04) = 20 ∧
    ((0.3 : ℝ) * 0.1 + 0.2 * 0.15) / 0.05 = 1.2 ∧
    ((0.2 : ℝ) * 0.1 + 0.3 * 0.15) / 0.05 = 1.3 := by norm_num

/-- Multiplier near the edge: product 0.08 gives multiplier 100. -/
theorem air_multiplier_edge :
    1 / ((0.3 : ℝ) * 0.3 - 0.08) = 100 := by norm_num

/-- Loop beats damping worked check: mu 0.3, 0.3, beta = delta = 0.4,
    inputs (0.1, 0.15). Formal fixed point (-9/7, -17/14), about
    (-1.29, -1.21), outside the box; no stable attainable steady state. -/
theorem air_repelling_fixed_point :
    ((0.3 : ℝ) * 0.1 + 0.4 * 0.15) / (0.3 * 0.3 - 0.4 * 0.4) = -9 / 7 ∧
    ((0.4 : ℝ) * 0.1 + 0.3 * 0.15) / (0.3 * 0.3 - 0.4 * 0.4) = -17 / 14 ∧
    (-9 / 7 : ℝ) < 0 ∧ (-17 / 14 : ℝ) < 0 := by norm_num

/-- Clipping check that passes: (1, 1) is sent to (1.0, 1.05),
    which clips back to (1, 1). -/
theorem air_clip_passes :
    min 1 (max 0 (1.0 : ℝ)) = 1 ∧
    min 1 (max 0 (1.05 : ℝ)) = 1 := by norm_num

/-- Clipping check that fails: fixed point (3, 2) clips to (1, 1),
    yet one clipped step sends (1, 1) to (1, 0.9) in the stated
    example, so (1, 1) is not a fixed point there. -/
theorem air_clip_fails :
    min 1 (max 0 (3 : ℝ)) = 1 ∧
    min 1 (max 0 (2 : ℝ)) = 1 ∧
    min 1 (max 0 (0.9 : ℝ)) = 0.9 ∧ (0.9 : ℝ) ≠ 1 := by norm_num

/-- Loop determinant identity: eigenvalues 1 ± sqrt(beta delta)
    multiply to 1 - beta delta when the product is nonnegative. -/
theorem air_loop_determinant (beta delta : ℝ)
    (h : 0 ≤ beta * delta) :
    (1 + Real.sqrt (beta * delta)) *
      (1 - Real.sqrt (beta * delta)) = 1 - beta * delta := by
  have hsq : Real.sqrt (beta * delta) ^ 2 = beta * delta :=
    Real.sq_sqrt h
  nlinarith [hsq]

/-- Correction 1: both eigenvalues above 1 in magnitude only when
    G > 4. G = 6: sqrt 6 > 2. G = 2: sqrt 2 < 2, so only
    lambda plus exceeds 1 there. -/
theorem air_g_threshold :
    (2 : ℝ) < Real.sqrt 6 ∧ Real.sqrt 2 < 2 := by
  constructor
  · have h : Real.sqrt 4 < Real.sqrt 6 :=
      Real.sqrt_lt_sqrt (by norm_num) (by norm_num)
    rwa [show Real.sqrt (4 : ℝ) = 2 by
      rw [show (4 : ℝ) = 2 ^ 2 by norm_num]
      exact Real.sqrt_sq (by norm_num)] at h
  · have h : Real.sqrt 2 < Real.sqrt 4 :=
      Real.sqrt_lt_sqrt (by norm_num) (by norm_num)
    rwa [show Real.sqrt (4 : ℝ) = 2 by
      rw [show (4 : ℝ) = 2 ^ 2 by norm_num]
      exact Real.sqrt_sq (by norm_num)] at h

/-- Negative product example: beta = -2, delta = 3, magnitude
    sqrt(7) above 1. Negative product does not falsify instability. -/
theorem air_negative_product :
    Real.sqrt 7 ^ 2 = 7 ∧ (1 : ℝ) < Real.sqrt 7 := by
  constructor
  · exact Real.sq_sqrt (by norm_num)
  · have h : Real.sqrt 1 < Real.sqrt 7 :=
      Real.sqrt_lt_sqrt (by norm_num) (by norm_num)
    simpa using h

/-- Negative product with damping, threshold arithmetic:
    mu 0.3, 0.3 gives threshold 0.51; mu 0.1, 0.1 gives 0.19.
    |G| = 0.25 is below 0.51 and above 0.19, matching the
    stable and unstable worked examples. -/
theorem air_negative_damped_thresholds :
    (0.3 : ℝ) + 0.3 - 0.3 * 0.3 = 0.51 ∧
    (0.1 : ℝ) + 0.1 - 0.1 * 0.1 = 0.19 ∧
    (0.25 : ℝ) < 0.51 ∧ ¬ (0.25 : ℝ) < 0.19 := by norm_num

/-- Zero case, one coupling: beta = 2, delta = 0, one-way linear
    growth. a_{t+1} = a_t + 2 f with f constant gives a_n = a_0 + 2 n f.
    G = 0 does not give decay. -/
theorem air_one_way_linear_growth (a : ℕ → ℝ) (f : ℝ)
    (hstep : ∀ t, a (t + 1) = a t + 2 * f) (n : ℕ) :
    a n = a 0 + 2 * n * f := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [hstep n, ih]
    push_cast
    ring

/-- Damped stability condition arithmetic, worked examples:
    mu 0.3, 0.3, product 0.04 stable, eigenvalues 0.9 and 0.5;
    mu 0.1, 0.1, product 0.05 unstable, condition fails. -/
theorem air_damped_examples :
    (0.04 : ℝ) < 0.3 * 0.3 ∧
    (0.9 : ℝ) + 0.5 = 2 - 0.3 - 0.3 ∧
    (0.9 : ℝ) * 0.5 = (1 - 0.3) * (1 - 0.3) - 0.04 ∧
    ¬ (0.05 : ℝ) < 0.1 * 0.1 := by norm_num

/-- Section 8 bound: dropping a branch of probability p changes any
    outcome probability by at most p. Core step: a contribution
    between 0 and p shifts a total by at most p. -/
theorem air_branch_drop_bound (total contrib p : ℝ)
    (h0 : 0 ≤ contrib) (hp : contrib ≤ p) :
    total ≤ total + contrib ∧ total + contrib ≤ total + p := by
  constructor <;> linarith

/-- Country calculation under independence: 1 - 0.99^10 is about
    9.6 percent; 1 - 0.99^20 is about 18.2 percent. Illustrations
    under independence, not forecasts. -/
theorem air_country_calculation :
    (0.095 : ℝ) < 1 - (0.99 : ℝ) ^ 10 ∧
    1 - (0.99 : ℝ) ^ 10 < 0.096 ∧
    (0.182 : ℝ) < 1 - (0.99 : ℝ) ^ 20 ∧
    1 - (0.99 : ℝ) ^ 20 < 0.183 := by norm_num

/-- Branch A grade arithmetic: one chance in a hundred is 0.01.
    Qualitative grade, not a measured probability. -/
theorem air_branch_a_grade : (1 : ℝ) / 100 = 0.01 := by norm_num
