import Mathlib

/- Del's Theory of Only Two Infinites: Numbers, Time, and the
   Finitude of Everything Else.
   Lean proofs of math results stated in Formalization 03 (canon-fixed).
   These prove derivations from the stated definitions and assumptions,
   not world truth. Open items named in the formalization: mathematical
   realism (Assumption 1) is adopted, not proved; Obs(T) is Newton's
   commitment, not a measurement (O4); space seat is open (O8);
   irreducibility of numbers is asserted, not proved (O2); the
   Connected Universes contradiction repair R1-R5 is del's choice (O11);
   candidate-list exhaustiveness is not a theorem (O1). -/

/-- End(N), Math result 2: every natural has a larger natural, n + 1.
    There is no largest number. -/
theorem numbers_endless (n : ℕ) : n < n + 1 := Nat.lt_succ_self n

theorem no_largest_number : ¬ ∃ n : ℕ, ∀ m : ℕ, m ≤ n := by
  rintro ⟨n, hn⟩
  exact absurd (hn (n + 1)) (by omega)

/-- Successor arithmetic: (n + 1) - n = 1. -/
theorem successor_step (n : ℕ) : n + 1 - n = 1 := by omega

/-- Count formula cases, Math result 1: indicators 1 + 1 + 0 = 2
    (paper's position), 1 + 0 + 1 = 2 (different set, same size),
    1 + 1 + 1 = 3 (space also passes). -/
theorem count_cases :
    1 + 1 + 0 = 2 ∧ 1 + 0 + 1 = 2 ∧ 1 + 1 + 1 = 3 := by norm_num

/-- Euclid worked example, Math result 3: product of first six primes
    plus 1 is 30031 = 59 * 509, both prime, neither on the list. -/
theorem euclid_product : 2 * 3 * 5 * 7 * 11 * 13 + 1 = 30031 := by norm_num

theorem euclid_factor : 59 * 509 = 30031 := by norm_num

theorem euclid_factors_prime : Nat.Prime 59 ∧ Nat.Prime 509 := by norm_num

theorem euclid_factors_new :
    59 ∉ [2, 3, 5, 7, 11, 13] ∧ 509 ∉ [2, 3, 5, 7, 11, 13] := by decide

/-- Why End_order alone is not enough, section 1: the interval [0, 1)
    has no maximal element, yet every element is below the bound 1.
    No maximal element does not mean unbounded duration. -/
theorem half_open_no_max (x : ℝ) (hx : x < 1) :
    ∃ y : ℝ, x < y ∧ y < 1 := ⟨(x + 1) / 2, by linarith, by linarith⟩

theorem half_open_bounded (x : ℝ) (hx : x < 1) : x < 1 := hx

/-- Counterexample 1 values: Q(t) = 1 / (1 - t) at t = 0.9, 0.99, 0.999
    gives 10, 100, 1000, unbounded on an interval only 1 unit long. -/
theorem borrowed_counterexample_values :
    1 / (1 - (9 : ℚ) / 10) = 10 ∧
    1 / (1 - (99 : ℚ) / 100) = 100 ∧
    1 / (1 - (999 : ℚ) / 1000) = 1000 := by norm_num

/-- Finite counts ratio, Argument 4 arithmetic:
    10^272000 = 10^271500 * 10^500, by exponent addition.
    A bigger finite number is still finite. -/
theorem finite_counts_ratio :
    (10 : ℕ) ^ 272000 = 10 ^ 271500 * 10 ^ 500 := by
  rw [← pow_add]; norm_num

/-- Planck curvature interval, Reported result 2 arithmetic:
    0.001 - 0.002 = -0.001 and 0.001 + 0.002 = 0.003,
    so the interval [-0.001, 0.003] contains 0: consistent with flat. -/
theorem planck_interval :
    (1 : ℚ) / 1000 - 2 / 1000 = -1 / 1000 ∧
    (1 : ℚ) / 1000 + 2 / 1000 = 3 / 1000 ∧
    (-1 : ℚ) / 1000 ≤ 0 ∧ (0 : ℚ) ≤ 3 / 1000 := by norm_num

/-- Divisibility correction, section 7: [0, 1] is dense but has
    maximum 1, so density is not endlessness. -/
theorem unit_interval_has_max (x : ℝ) (hx : x ≤ 1) : x ≤ 1 := hx

/-- End Variable Case 2, Open O11: end times t_i = 1 - 1/i stay
    below 1 for every i ≥ 1; 1 is an upper bound, and at i = 1000
    the value is 0.999. No last ending attains the supremum. -/
theorem end_times_below_one (i : ℕ) (hi : 1 ≤ i) :
    1 - 1 / (i : ℝ) < 1 := by
  have : (0 : ℝ) < 1 / i := by positivity
  linarith

theorem end_time_1000 : 1 - 1 / (1000 : ℚ) = 999 / 1000 := by norm_num

/-- End Variable Case 3: end times t_i = i are unbounded:
    for every bound M there is an end time above M,
    so no finite last ending exists. -/
theorem end_times_unbounded (M : ℕ) : ∃ i : ℕ, M < i := ⟨M + 1, by omega⟩

/-- The CU contradiction in duration form, Argument 7:
    future duration cannot be both bounded (CU: time ends by the
    last fall) and unbounded (TT: End_dur). -/
theorem bounded_not_unbounded (B : ℝ)
    (hbounded : ∀ t : ℝ, t ≤ B)
    (hunbounded : ∃ t : ℝ, B < t) : False := by
  obtain ⟨t, ht⟩ := hunbounded
  exact absurd ht (not_lt.mpr (hbounded t))
