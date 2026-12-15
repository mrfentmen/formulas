import Mathlib

/- Del's Theory of Collective Manifestation: Lean proofs of the math
   results in Formalization 03 (canon-fixed, 2026-12-02).
   These prove derivations from the stated assumptions, not world truth.
   Open items named in the formalization and not proved here:
   O1 gamma and epsilon unmeasured; O2 ACE for Channels 1-4 unmeasured;
   O3 Channel 5 experiment is narrow (AI discourse, not full archive);
   O4 mu_a and mu_f unmeasured; O6 channels correlated;
   O7 P2 untested; O8 total archive effect TE_m unmeasured;
   O9 draft threshold 0.10 unconfirmed by del;
   O10 discrete time unconfirmed; O11 Postulate 1 dates unlisted;
   O12 attribution method crude (normalized indices, not responsibility).
   Channel 5 numbers below are the reported Tice et al. results;
   Lean checks the differences, not the experiment. -/

/-- Section 3: normalized absolute effect indices sum to 1.
    Arithmetic, not a discovery, and not percentages of responsibility. -/
theorem cm_kappa_sum_one (a : Fin 5 → ℝ)
    (hD : (∑ j, |a j|) ≠ 0) :
    ∑ k, |a k| / (∑ j, |a j|) = 1 := by
  rw [← Finset.sum_div]
  exact div_self hD

/-- Section 2 core step: if channel paths, direct path, and interaction
    all contribute zero, the total effect is zero. Contrapositive is
    the stated math result: nonzero TE means at least one is nonzero. -/
theorem cm_total_effect_zero (chan direct inter : ℝ)
    (h1 : chan = 0) (h2 : direct = 0) (h3 : inter = 0) :
    chan + direct + inter = 0 := by rw [h1, h2, h3]; norm_num

/-- Channel 5 reported differences, Article sourced:
    misaligned vs unfiltered +0.061, aligned vs unfiltered -0.355,
    unfiltered vs filtered +0.138, misaligned vs filtered +0.199,
    aligned vs filtered -0.217, filtered+alignment vs filtered -0.267. -/
theorem cm_channel5_article :
    (0.508 : ℝ) - 0.447 = 0.061 ∧
    (0.092 : ℝ) - 0.447 = -0.355 ∧
    (0.447 : ℝ) - 0.309 = 0.138 ∧
    (0.508 : ℝ) - 0.309 = 0.199 ∧
    (0.092 : ℝ) - 0.309 = -0.217 ∧
    (0.042 : ℝ) - 0.309 = -0.267 := by norm_num

/-- Channel 5 reported differences, Textbook sourced (held out):
    aligned vs unfiltered -0.337, misaligned vs filtered +0.184,
    aligned vs filtered -0.158, misaligned vs unfiltered +0.005,
    unfiltered vs filtered +0.179. The misaligned effect does not
    generalize; the aligned effect does. -/
theorem cm_channel5_textbook :
    (0.059 : ℝ) - 0.396 = -0.337 ∧
    (0.401 : ℝ) - 0.217 = 0.184 ∧
    (0.059 : ℝ) - 0.217 = -0.158 ∧
    (0.401 : ℝ) - 0.396 = 0.005 ∧
    (0.396 : ℝ) - 0.217 = 0.179 := by norm_num

/-- Loop eigenvalues core identity: for gamma * epsilon ≥ 0,
    (1 + sqrt(ge)) (1 - sqrt(ge)) = 1 - ge, the determinant of
    J = [[1, gamma], [epsilon, 1]]. -/
theorem cm_loop_determinant (gamma epsilon : ℝ)
    (h : 0 ≤ gamma * epsilon) :
    (1 + Real.sqrt (gamma * epsilon)) *
      (1 - Real.sqrt (gamma * epsilon)) = 1 - gamma * epsilon := by
  have hsq : Real.sqrt (gamma * epsilon) ^ 2 = gamma * epsilon :=
    Real.sq_sqrt h
  nlinarith [hsq]

/-- Undamped instability, positive product: lambda plus = 1 + sqrt(ge)
    exceeds 1 whenever ge > 0. Built into the diagonal of 1,
    as the formalization warns; not a finding about the world. -/
theorem cm_loop_lambda_plus_gt_one (gamma epsilon : ℝ)
    (h : 0 < gamma * epsilon) :
    1 < 1 + Real.sqrt (gamma * epsilon) := by
  have : 0 < Real.sqrt (gamma * epsilon) := Real.sqrt_pos.mpr h
  linarith

/-- Negative product example: gamma = -2, epsilon = 3, magnitude
    sqrt(1 + 6) = sqrt(7), above 1. A negative product does not
    falsify instability. -/
theorem cm_negative_product_magnitude :
    Real.sqrt 7 ^ 2 = 7 ∧ (1 : ℝ) < Real.sqrt 7 := by
  constructor
  · exact Real.sq_sqrt (by norm_num)
  · have h : Real.sqrt 1 < Real.sqrt 7 :=
      Real.sqrt_lt_sqrt (by norm_num) (by norm_num)
    simpa using h

/-- Zero case, one coupling: gamma = 2, epsilon = 0 gives one-way
    interaction with linear growth. If framing f is constant and
    a_{t+1} = a_t + 2 f, then a_n = a_0 + 2 n f. -/
theorem cm_one_way_linear_growth (a : ℕ → ℝ) (f : ℝ)
    (hstep : ∀ t, a (t + 1) = a t + 2 * f) (n : ℕ) :
    a n = a 0 + 2 * n * f := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [hstep n, ih]
    push_cast
    ring

/-- Damped loop Jury condition (i) identity:
    1 - tr + det = mu_a * mu_f - gamma * epsilon, where
    tr = 2 - mu_a - mu_f and det = (1 - mu_a)(1 - mu_f) - ge. -/
theorem cm_jury_condition_i (mu_a mu_f gamma epsilon : ℝ) :
    1 - (2 - mu_a - mu_f) +
        ((1 - mu_a) * (1 - mu_f) - gamma * epsilon)
      = mu_a * mu_f - gamma * epsilon := by ring

/-- Determinant of J_damped minus identity worked checks:
    mu 0.3, 0.4, ge 0.05 gives 0.07;
    mu 0.1, 0.1, ge 0.05 gives -0.04. -/
theorem cm_damped_det_examples :
    (0.3 : ℝ) * 0.4 - 0.05 = 0.07 ∧
    (0.1 : ℝ) * 0.1 - 0.05 = -0.04 := by norm_num

/-- Damped worked example, stable: mu_a = mu_f = 0.3, ge = 0.04.
    Eigenvalues 0.9 and 0.5: sum is the trace 1.4,
    product is the determinant 0.45. -/
theorem cm_damped_stable_example :
    (0.9 : ℝ) + 0.5 = 2 - 0.3 - 0.3 ∧
    (0.9 : ℝ) * 0.5 = (1 - 0.3) * (1 - 0.3) - 0.04 ∧
    (0.04 : ℝ) < 0.3 * 0.3 := by norm_num

/-- Damped worked example, unstable: mu_a = mu_f = 0.1, ge = 0.05.
    Condition (i) fails, -0.04, so the loop escalates:
    ge exceeds mu_a * mu_f. -/
theorem cm_damped_unstable_example :
    (0.1 : ℝ) * 0.1 - 0.05 = -0.04 ∧
    ¬ (0.05 : ℝ) < 0.1 * 0.1 := by norm_num

/-- Jury quantities for the stable example: (i) 0.05, (ii) 2.85,
    det 0.45, all as required. -/
theorem cm_jury_stable_quantities :
    (3 : ℝ) / 10 * (3 / 10) - 4 / 100 = 5 / 100 ∧
    (4 : ℝ) - 2 * (3 / 10 + 3 / 10) + 3 / 10 * (3 / 10) - 4 / 100 = 285 / 100 ∧
    (1 - 3 / 10 : ℝ) * (1 - 3 / 10) - 4 / 100 = 45 / 100 := by
  refine ⟨?_, ?_, ?_⟩ <;> norm_num
