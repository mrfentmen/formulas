import Mathlib

/- Del's Theory of a One Way Street: Why Time Travel Only Runs Forward.
   Lean proofs of stated math/logic/geometry in the formalization.
   Derivations from definitions and reported numbers, not world truth:
   headline claim is a judgment on the record, not a theorem.
   Open: proper-time formula (O1), satellite correction size (O2),
   exotic matter price (O3), chronology protection unproved (O4),
   two-time coordinate model (O5), hyperbolicity statement (O6),
   stability boundary (O7), branch barrier size (O8),
   judgment-not-theorem status (O9), apparition analogy (O10).
   Counting argument belongs to another paper, excluded here. -/

/-- Reported flown-clock arithmetic: west +273 ns, east -59 ns,
    gap 332 ns. Numbers reported, arithmetic checked. -/
theorem ows_clock_gap : (273 : ℤ) - (-59) = 332 := by norm_num

/-- Signed difference definition: traveller living less gives
    negative Delta_tau, the forward-travel sign convention. -/
theorem ows_forward_sign (tau_traveller tau_home : ℝ)
    (h : tau_traveller < tau_home) :
    tau_traveller - tau_home < 0 := by linarith

/-- Logic note 1: backward claim B requires all three legs defeated.
    If any leg stands, B is not established. Conjunction logic only. -/
theorem ows_three_legs (B L1 L2 L3 : Prop)
    (hB : B → ¬L1 ∧ ¬L2 ∧ ¬L3) (hL1 : L1) : ¬B := by
  intro h
  exact (hB h).1 hL1

theorem ows_three_legs_second (B L1 L2 L3 : Prop)
    (hB : B → ¬L1 ∧ ¬L2 ∧ ¬L3) (hL2 : L2) : ¬B := by
  intro h
  exact (hB h).2.1 hL2

theorem ows_three_legs_third (B L1 L2 L3 : Prop)
    (hB : B → ¬L1 ∧ ¬L2 ∧ ¬L3) (hL3 : L3) : ¬B := by
  intro h
  exact (hB h).2.2 hL3

/-- Dimension counts: our world 3 space + 1 time = 4 coordinates;
    two-time world 3 + 2 = 5, a different geometry. -/
theorem ows_dimension_counts : 3 + 1 = 4 ∧ 3 + 2 = 5 := by norm_num

/-- Math result 2, definitional: branching raises timeline count
    while dimension counts stay fixed, under Definitions 6 and 7. -/
theorem ows_branching_counts (n_timelines_before n_timelines_after : ℕ)
    (h : n_timelines_before < n_timelines_after) :
    n_timelines_before < n_timelines_after ∧ (3 : ℕ) = 3 ∧ (1 : ℕ) = 1 :=
  ⟨h, rfl, rfl⟩

/-- Flatland cross-section: r(z)^2 = R^2 - z^2 for r(z) = sqrt(R^2-z^2),
    when the slice exists, z^2 <= R^2. -/
theorem ows_flatland_radius_sq (R z : ℝ) (h : z ^ 2 ≤ R ^ 2) :
    Real.sqrt (R ^ 2 - z ^ 2) ^ 2 = R ^ 2 - z ^ 2 := by
  rw [Real.sq_sqrt]
  linarith

/-- Centre crossing: r(0) = R for nonnegative radius R.
    Condition R >= 0 stated; sqrt(R^2) = R fails for negative R. -/
theorem ows_flatland_centre (R : ℝ) (hR : 0 ≤ R) :
    Real.sqrt (R ^ 2 - 0 ^ 2) = R := by
  simp [Real.sqrt_sq hR]

/-- Surface crossing: r(R) = 0 and r(-R) = 0, circle shrunk to a point.
    Derivative undefined at endpoints, not formalized as a value. -/
theorem ows_flatland_endpoints (R : ℝ) :
    Real.sqrt (R ^ 2 - R ^ 2) = 0 ∧ Real.sqrt (R ^ 2 - (-R) ^ 2) = 0 := by
  constructor <;> simp

/-- Worked values R = 1: centre radius 1, surface radius 0,
    halfway radius squared 3/4, area factor 3/4 of pi. -/
theorem ows_flatland_worked :
    (1 : ℚ) ^ 2 - 0 = 1 ∧ (1 : ℚ) ^ 2 - 1 ^ 2 = 0 ∧
    (1 : ℚ) ^ 2 - (1 / 2) ^ 2 = 3 / 4 := by norm_num

/-- Area A(z) = pi (R^2 - z^2) is largest at the centre:
    A(z) <= A(0) for R >= 0. -/
theorem ows_flatland_area_max (R z : ℝ) :
    Real.pi * (R ^ 2 - z ^ 2) ≤ Real.pi * (R ^ 2 - 0 ^ 2) := by
  have hpi : 0 ≤ Real.pi := le_of_lt Real.pi_pos
  have hz : 0 ≤ z ^ 2 := sq_nonneg z
  nlinarith [hpi, hz]

/-- Derivative sign form on open interval: -z / sqrt(R^2-z^2) is
    positive while z < 0 (growing) and negative while z > 0
    (shrinking), when denominator positive. -/
theorem ows_flatland_growing (R z : ℝ)
    (hz : z < 0) (hden : 0 < Real.sqrt (R ^ 2 - z ^ 2)) :
    0 < -z / Real.sqrt (R ^ 2 - z ^ 2) := by
  apply div_pos _ hden
  linarith

theorem ows_flatland_shrinking (R z : ℝ)
    (hz : 0 < z) (hden : 0 < Real.sqrt (R ^ 2 - z ^ 2)) :
    -z / Real.sqrt (R ^ 2 - z ^ 2) < 0 := by
  apply div_neg_of_neg_of_pos _ hden
  linarith

/-- Overwrite model: one record holding Q and not Q is a contradiction. -/
theorem ows_overwrite_contradiction (Q : Prop) : ¬ (Q ∧ ¬Q) := by
  intro h
  exact h.2 h.1
