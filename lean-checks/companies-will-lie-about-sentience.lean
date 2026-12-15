import Mathlib

/- Del's Theory on Why and How Companies Will Lie About Sentience
   Before It Is Ever Proven. Lean proofs of the formalization's
   stated equations. These prove derivations from the stated
   assumptions, not world truth: utilities are unmeasured,
   scores are provisional baselines, blind independent scoring,
   financial inputs, the four-condition cage, and the human
   belief experiment remain open. The dated prediction is
   graded by calendar, not by this file. -/

/-- Equation (1) equals equation (3): claiming beats both denying
    and hinting iff both deltas are positive. -/
theorem flip_iff (Uc Ud Uh : ℝ) :
    max Ud Uh < Uc ↔ 0 < Uc - Ud ∧ 0 < Uc - Uh := by
  constructor
  · intro h
    constructor <;> linarith [le_max_left Ud Uh, le_max_right Ud Uh]
  · rintro ⟨h1, h2⟩
    exact max_lt (by linarith) (by linarith)

/-- Validation V = T * indicator(Z = passed): if no accepted test
    exists (T = 0), V = 0 whatever Z is. A test existing alone
    does not validate; passing is required. -/
theorem no_test_no_validation (z : ℝ) : (0 : ℝ) * z = 0 := by ring

theorem test_and_pass_validates : (1 : ℝ) * 1 = 1 := by norm_num

theorem test_without_pass : (1 : ℝ) * 0 = 0 := by norm_num

/-- Watchlist index maximum: seven factors each at most 3 give
    I(t) ≤ 21. I(t) is a monitoring index, not payoff. -/
theorem index_max (M D X R L F K : ℝ)
    (hM : M ≤ 3) (hD : D ≤ 3) (hX : X ≤ 3) (hR : R ≤ 3)
    (hL : L ≤ 3) (hF : F ≤ 3) (hK : K ≤ 3) :
    M + D + X + R + L + F + K ≤ 21 := by linarith

/-- Provisional baseline scores, December 2026, NA 0 each.
    ChatGPT 13, Meta 11, Claude 10, of 21. -/
theorem score_chatgpt : 2 + 3 + 2 + 2 + 1 + 1 + 2 = 13 := by norm_num

theorem score_meta : 2 + 3 + 1 + 0 + 1 + 1 + 3 = 11 := by norm_num

theorem score_claude : 1 + 2 + 1 + 2 + 2 + 1 + 1 = 10 := by norm_num

/-- Ranking of the provisional baselines. -/
theorem score_ranking : (10 : ℝ) < 11 ∧ (11 : ℝ) < 13 := by norm_num

/-- Belief hypothesis B = setup / (setup + exits) lies in [0, 1]
    for nonnegative setup and exits with positive total.
    B is proposed, not measured; human belief was not measured. -/
theorem belief_bounds (setup exits : ℝ)
    (hs : 0 ≤ setup) (he : 0 ≤ exits) (htot : 0 < setup + exits) :
    0 ≤ setup / (setup + exits) ∧ setup / (setup + exits) ≤ 1 := by
  constructor
  · exact div_nonneg hs (le_of_lt htot)
  · rw [div_le_one htot]; linarith

/-- Equal setup and exits give B = 1/2. -/
theorem belief_equal (s : ℝ) (hs : s ≠ 0) :
    s / (s + s) = 1 / 2 := by
  rw [show s + s = 2 * s by ring]
  field_simp
  ring

/-- Competition term: a rival announcement raising claim payoff by G
    and lowering denial payoff by Q raises Delta U_C,D by G + Q. -/
theorem competition_raises_delta (Uc Ud G Q : ℝ) :
    (Uc + G) - (Ud - Q) = (Uc - Ud) + (G + Q) := by ring

/-- Break-even revenue versus hinting: Delta U_C,H > 0 exactly when
    delta revenue exceeds delta cost minus the other gains.
    Inputs are unknown today; the equation is ready for sourced inputs. -/
theorem breakeven_iff (dR dData dRet dFirst dCost : ℝ) :
    0 < dR + dData + dRet + dFirst - dCost ↔
      dCost - dData - dRet - dFirst < dR := by
  constructor <;> intro h <;> linarith

/-- Flip threshold R*_flip = max(R*_D, R*_H) is at least each
    threshold: actual delta revenue must exceed both. -/
theorem flip_threshold_ge (rD rH : ℝ) :
    rD ≤ max rD rH ∧ rH ≤ max rD rH :=
  ⟨le_max_left _ _, le_max_right _ _⟩

/-- Dated prediction probabilities are ordered:
    0.25 by 2028, 0.50 by 2030, 0.75 by 2033, cumulative. -/
theorem forecast_ordered :
    (0.25 : ℝ) < 0.50 ∧ (0.50 : ℝ) < 0.75 ∧ (0.75 : ℝ) ≤ 1 := by norm_num

/-- Five in ten is one half: the companion-user prediction threshold. -/
theorem five_in_ten : (5 : ℝ) / 10 = 1 / 2 := by norm_num
