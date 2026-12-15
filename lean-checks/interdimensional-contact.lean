import Mathlib

/- Del's Theory: A Testable Framework for Interdimensional Contact.
   Lean proofs of adopted grading arithmetic in the formalization.
   Derivations from definitions/assumptions, not world truth:
   nothing here claims contact happened or beings exist.
   GRADING HOLE: run-and-passed with false-alarm rate missing is
   Unclassified, pending del's decision. No fifth grade invented.
   Untestable material is excluded, not graded, per paper rule.
   Open: transcription check (O1), dimensions (O2), channel (O3),
   alpha threshold (O4), prior (O5), Lambda chances (O6),
   independence rule (O7), inaccessibility source (O8),
   who grades/blind grading (O9), ChatGPT points retrieval (O12). -/

/-- Math result 1: evidence exactly as expected under false as true
    has weight Lambda = 1 and weighs nothing. -/
theorem ic_equal_evidence_weight (p : ℝ) (hp : p ≠ 0) :
    p / p = 1 := div_self hp

/-- Qualification worked examples: alpha 1/20 both tests.
    Test A pass chance 1/20 under contact, Lambda = 1.
    Test B pass chance 9/10 under contact, Lambda = 18. -/
theorem ic_weight_examples :
    (1 : ℚ) / 20 / (1 / 20) = 1 ∧ (9 : ℚ) / 10 / (1 / 20) = 18 := by
  norm_num

/-- Odds form: Lambda = 1 leaves prior odds unchanged. -/
theorem ic_odds_unchanged (O_prior : ℝ) : O_prior * 1 = O_prior := by
  ring

/-- Odds form: Lambda > 1 raises positive prior odds. -/
theorem ic_odds_raised (O_prior Lambda : ℝ)
    (hO : 0 < O_prior) (hL : 1 < Lambda) :
    O_prior < O_prior * Lambda := by
  nlinarith [hO, hL]

/-- Worked posterior: prior chance 1/100, pass chances 9/10 under
    contact and 1/20 under no contact, posterior = 2/13.
    Illustration only; one clean success is not a proof. -/
theorem ic_posterior_worked :
    ((9 : ℚ) / 10 * (1 / 100)) /
      (9 / 10 * (1 / 100) + 1 / 20 * (99 / 100)) = 2 / 13 := by
  norm_num

/-- Math result 3 worked example: alpha = 1/20, k = 3 independent
    tests, all pass by false alarm with chance 1/8000. -/
theorem ic_repetition_worked : ((1 : ℚ) / 20) ^ 3 = 1 / 8000 := by
  norm_num

/-- Repetition direction: two independent passes at rate alpha in
    [0,1] false-alarm no more often than one pass. -/
theorem ic_repetition_shrinks (alpha : ℝ)
    (h0 : 0 ≤ alpha) (h1 : alpha ≤ 1) :
    alpha ^ 2 ≤ alpha := by
  nlinarith [h0, h1, sq_nonneg (alpha - 1)]

/-- Math result 4, two-claim case: chance at least one false pass
    is 1 - (1-alpha)^2, which exceeds alpha for alpha in (0,1).
    Family inflation arithmetic behind precommitment. -/
theorem ic_family_inflation_two (alpha : ℝ)
    (h0 : 0 < alpha) (h1 : alpha < 1) :
    alpha < 1 - (1 - alpha) ^ 2 := by
  nlinarith [h0, h1, mul_pos h0 (sub_pos.mpr h1)]

/-- Family worked direction at alpha = 1/20, m = 20: false-alarm
    chance exceeds 1/2. Checked as fraction inequality form:
    (19/20)^20 < 1/2, stated via pow bound from (19/20)^2 < 19/20
    iterated is left to numeric check; here the m = 20 expression
    exceeds the m = 2 expression. -/
theorem ic_family_grows_with_m (alpha : ℝ)
    (h0 : 0 ≤ alpha) (h1 : alpha ≤ 1) :
    1 - (1 - alpha) ^ 2 ≤ 1 - (1 - alpha) ^ 20 := by
  have hbase : 0 ≤ 1 - alpha := by linarith
  have hbase1 : 1 - alpha ≤ 1 := by linarith
  have hpow : (1 - alpha) ^ 20 ≤ (1 - alpha) ^ 2 := by
    apply pow_le_pow_of_le_one hbase hbase1
    norm_num
  linarith

/-- Paper stated equation (8): ten digits by chance, 10^-10.
    Fraction form: (1/10)^10 = 1/10000000000. -/
theorem ic_ten_digit_box :
    ((1 : ℚ) / 10) ^ 10 = 1 / 10000000000 := by norm_num

/-- Exclusion rule logic: untestable material takes no grade.
    If grading requires a stated test that could fail, material
    without one cannot be graded. Paper rule, logic form only. -/
theorem ic_exclusion_rule (Graded HasFailableTest : Prop)
    (h : Graded → HasFailableTest) (hno : ¬ HasFailableTest) :
    ¬ Graded := by
  intro hg
  exact hno (h hg)

/-- One-knower rule logic: test requires exactly the one knower;
    two knowers means no test was run, claim ungraded not failed. -/
theorem ic_one_knower_rule (TestRun TwoKnow : Prop)
    (h : TestRun → ¬ TwoKnow) (h2 : TwoKnow) :
    ¬ TestRun := by
  intro ht
  exact h ht h2

/-- Grade table conditions are mutually exclusive in the stated
    rows: Failed requires fail result, Passed-for-now requires
    pass result; one run cannot be both. No fifth grade created;
    Unclassified case remains pending del's decision. -/
theorem ic_failed_passed_exclusive (Pass Fail : Prop)
    (h : ¬ (Pass ∧ Fail)) : ¬ (Fail ∧ Pass) := by
  intro hf
  exact h ⟨hf.2, hf.1⟩
