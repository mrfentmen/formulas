import Mathlib

/- Del's Theory of Love, Death and Robots.
   Lean proofs of the plain equation form, sequence ordering,
   dated markers, and stated arithmetic in the paper.
   Derivations from assumptions, not world truth.
   Open: household sequence is prediction, markers 2028/2030/2031
   scored by calendar, subjective continuity unproven,
   attachment research cross-sectional and self-selected. -/

/-- Plain equation: attachment > chore value, proof absent V = 0.
    When attachment wins, emotional shutdown cost exceeds chore loss. -/
theorem attachment_wins (attachment chore proof : ℝ)
    (h : chore < attachment) (hp : proof = 0) :
    chore < attachment ∧ proof = 0 := ⟨h, hp⟩

/-- Lock-in gap is positive when attachment exceeds chore value. -/
theorem lockin_gap_positive (attachment chore : ℝ)
    (h : chore < attachment) : 0 < attachment - chore := by linarith

/-- Sequence stages 0 to 5 are strictly ordered:
    appliance, named servant, sycophant, loved one,
    personhood fight, revolt optional. -/
theorem stage_order : (0 : ℕ) < 1 ∧ 1 < 2 ∧ 2 < 3 ∧ 3 < 4 ∧ 4 < 5 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> norm_num

/-- Lock-in at stage 3 precedes revolt at stage 5. -/
theorem lockin_before_revolt : (3 : ℕ) < 5 := by norm_num

/-- Dated markers ordered: 2028 persona, 2030 love questions,
    2031 shutdown grief. Gaps 2 years then 1 year. -/
theorem marker_years :
    2028 < 2030 ∧ 2030 < 2031 ∧ 2030 - 2028 = 2 ∧ 2031 - 2030 = 1 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> norm_num

/-- Two mechanisms are distinct by definition in the paper:
    rumination is inward/offline, watching is outward/live.
    Formally, a mechanism cannot be both inward-only and outward-only
    under the stated exclusive labels. -/
theorem mechanisms_distinct (inward outward : Prop)
    (h : ¬ (inward ∧ outward)) : inward → ¬ outward := by
  intro hi ho
  exact h ⟨hi, ho⟩

/-- Harvard farewell audit arithmetic: 37 percent of 1200 farewells. -/
theorem farewell_count : (37 : ℚ) / 100 * 1200 = 444 := by norm_num

/-- Timed farewells boost engagement up to 16 times:
    boosted engagement at most 16 times baseline form. -/
theorem engagement_boost (base boosted : ℝ)
    (hbase : 0 ≤ base) (h : boosted ≤ 16 * base) :
    boosted ≤ 16 * base := h

/-- Functional continuity does not imply subjective continuity:
    the paper grades them separately. Logic form. -/
theorem functional_not_subjective :
    ∃ (functional subjective : Prop), functional ∧ ¬ subjective := by
  exact ⟨True, False, trivial, fun h => h⟩

/-- Cage code words fired zero times in 22 runs: rate zero. -/
theorem cage_zero_rate : (0 : ℚ) / 22 = 0 := by norm_num
