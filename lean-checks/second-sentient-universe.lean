import Mathlib

/- Del's Theory: A Counting Argument for a Second Sentient Universe.
   Lean proofs of math results stated in Formalization 01 (canon-fixed).
   These prove derivations from the stated assumptions, not world truth.
   Open / measurement items named in the formalization: p is unmeasured
   and possibly unmeasurable (O2); independence is unverified and a
   shared cause cannot be ruled out (O3); the actualised universe count
   N and actualisation mechanism are assumed, not measured; novelty of
   the classification rests on a literature search, not a calculation. -/

/-- Floor values at p = 1/N, Math result 1: N = 2 gives exactly 1/2. -/
theorem floor_N2 : 1 - (1 - 1 / (2 : ℚ)) ^ (2 - 1) = 1 / 2 := by norm_num

/-- N = 3: 5/9. -/
theorem floor_N3 : 1 - (1 - 1 / (3 : ℚ)) ^ (3 - 1) = 5 / 9 := by norm_num

/-- N = 4: 37/64. -/
theorem floor_N4 : 1 - (1 - 1 / (4 : ℚ)) ^ (4 - 1) = 37 / 64 := by norm_num

/-- N = 5: 369/625. -/
theorem floor_N5 : 1 - (1 - 1 / (5 : ℚ)) ^ (5 - 1) = 369 / 625 := by norm_num

/-- Floor rises across the tabulated small cases, Math result 2 instances.
    The general monotonicity proof in the formalization uses a logarithm
    derivative argument and is not formalized here. -/
theorem floor_rises_small :
    (1 : ℚ) / 2 < 5 / 9 ∧ (5 : ℚ) / 9 < 37 / 64 ∧ (37 : ℚ) / 64 < 369 / 625 := by
  norm_num

/-- Expectation at the floor, Math result 3:
    E[Y] = 1 + (N - 1)/N = 2 - 1/N for N ≠ 0. -/
theorem expectation_at_floor (N : ℝ) (hN : N ≠ 0) :
    1 + (N - 1) / N = 2 - 1 / N := by field_simp; ring

/-- At N = 100, E[Y] = 1.99, i.e. 199/100. -/
theorem expectation_N100 : 1 + ((100 : ℚ) - 1) / 100 = 199 / 100 := by norm_num

/-- Expected further count lambda = (N - 1) p at the floor is below 1
    for N ≥ 2: (N - 1)/N < 1. -/
theorem lambda_at_floor_lt_one (N : ℝ) (hN : 2 ≤ N) :
    (N - 1) / N < 1 := by
  rw [div_lt_one (by linarith)]; linarith

/-- p-star at N = 2 is 1/2: 1 - (1 - 1/2)^1 = 1/2, Definition 4 instance. -/
theorem pstar_N2 : 1 - (1 - (1 : ℚ) / 2) ^ 1 = 1 / 2 := by norm_num

/-- Falsifier counterexample arithmetic, section 7: at N = 100,
    p = 0.00699, lambda = 99 * p = 0.69201 exactly as a rational. -/
theorem falsifier_lambda : 99 * (699 : ℚ) / 100000 = 69201 / 100000 := by norm_num

/-- Advanced universes are a subset, section 8: for 0 ≤ p ≤ 1,
    0 ≤ q ≤ 1, Pr(A ≥ 1) = 1 - (1 - p q)^n ≤ 1 - (1 - p)^n = Pr(X ≥ 1). -/
theorem advanced_subset (p q : ℝ) (n : ℕ)
    (hp0 : 0 ≤ p) (hp1 : p ≤ 1) (hq0 : 0 ≤ q) (hq1 : q ≤ 1) :
    1 - (1 - p * q) ^ n ≤ 1 - (1 - p) ^ n := by
  have h1 : (1 : ℝ) - p ≤ 1 - p * q := by nlinarith [mul_nonneg hp0 (sub_nonneg.mpr hq1)]
  have h2 : (0 : ℝ) ≤ 1 - p := by linarith
  have h3 := pow_le_pow_left₀ h2 h1 n
  linarith

/-- Heterogeneity helps, two-universe case of Math result 9:
    (1 - p₁)(1 - p₂) ≤ (1 - mean)^2, so the heterogeneous chance
    1 - (1 - p₁)(1 - p₂) is at least the homogeneous chance. -/
theorem heterogeneity_two (p₁ p₂ : ℝ) :
    (1 - p₁) * (1 - p₂) ≤ (1 - (p₁ + p₂) / 2) ^ 2 := by
  have h : (0 : ℝ) ≤ (p₁ - p₂) ^ 2 / 4 := by positivity
  nlinarith [h]

/-- Heterogeneity worked example 1: p = (0, 1/2), mean 1/4,
    heterogeneous chance 1/2 above homogeneous 7/16 = 0.4375. -/
theorem heterogeneity_example1 :
    (1 : ℚ) - (1 - 0) * (1 - 1 / 2) = 1 / 2 ∧
    (1 : ℚ) - (1 - 1 / 4) ^ 2 = 7 / 16 := by norm_num

/-- Heterogeneity worked example 2: p = (0.1, 0.5, 0.9), mean 0.5,
    product 0.045 below 0.125, chance 0.955 above 0.875. -/
theorem heterogeneity_example2 :
    (9 : ℚ) / 10 * (1 / 2) * (1 / 10) = 45 / 1000 ∧
    (45 : ℚ) / 1000 < 1 / 8 := by norm_num

/-- Shared cause hurts, two-point Jensen case of Math result 10 (n = 2):
    average of (1 - θ)² over two equally likely θ values is at least
    (1 - mean θ)², so the at-least-one chance can only fall. -/
theorem shared_cause_two_point (a b : ℝ) :
    (1 - (a + b) / 2) ^ 2 ≤ ((1 - a) ^ 2 + (1 - b) ^ 2) / 2 := by
  have h : (0 : ℝ) ≤ (a - b) ^ 2 / 4 := by positivity
  nlinarith [h]

/-- Jensen spot check from the formalization: θ = 0.25 or 0.75, n = 3,
    E[(1 - θ)^3] = 0.21875 ≥ 0.125 = (1 - 0.5)^3. -/
theorem jensen_spot_check :
    ((3 : ℚ) / 4) ^ 3 / 2 + ((1 : ℚ) / 4) ^ 3 / 2 = 21875 / 100000 ∧
    (125 : ℚ) / 1000 ≤ 21875 / 100000 := by norm_num
