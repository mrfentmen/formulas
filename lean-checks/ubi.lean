import Mathlib

/- Del's Theory: UBI Is Coming. We Are Already Late.
   Lean proofs of math results stated in Formalization 03 (canon-fixed).
   These prove derivations from the stated assumptions, not world truth.
   The arithmetic does NOT prove UBI: Math result 5 states UBI is not
   entailed by the budget identity. Open / measurement items: Premise P
   (Assumptions 1-3) is unstated by del; adoption rates r are assumed,
   not measured (O8); layer boundary, employment equation, debt
   sustainability, and prediction measures are open (O5, O6, O7, O12). -/

/-- Engine condition worked example, Definition 1: K = 500, p = 30/month.
    At H = 24, saving is 720 - 500 = 220. -/
theorem engine_example : 24 * 30 - 500 = 220 := by norm_num

/-- With upkeep u = 5/month: 500 + 24*5 = 620 < 720, saving 100. -/
theorem engine_example_upkeep : 500 + 24 * 5 = 620 ∧ 720 - 620 = 100 := by norm_num

/-- Payback horizon with upkeep: 500 + 5H < 30H exactly when H > 20. -/
theorem engine_payback (H : ℝ) : 500 + 5 * H < 30 * H ↔ 20 < H := by
  constructor <;> intro h <;> linarith

/-- Demand erosion, Math result 1: residual demand factor (1 - a s)
    strictly falls as adoption a rises, when s > 0 and D > 0. -/
theorem demand_erosion (a₁ a₂ s D : ℝ)
    (h : a₁ < a₂) (hs : 0 < s) (hD : 0 < D) :
    (1 - a₂ * s) * D < (1 - a₁ * s) * D := by nlinarith [mul_pos hs hD]

/-- At full adoption with s = 1, residual demand is zero. -/
theorem demand_erosion_full (D : ℝ) : (1 - 1 * (1 : ℝ)) * D = 0 := by ring

/-- Worked example: a = 0.9, s = 0.8 gives residual share 0.28,
    28 units of D = 100. -/
theorem residual_example :
    1 - (9 : ℚ) / 10 * (8 / 10) = 28 / 100 ∧ 100 * (28 : ℚ) / 100 = 28 := by norm_num

/-- Exit threshold, Definition 8: for p > c, profit (p - c) D_r - F ≤ 0
    exactly when D_r ≤ F / (p - c). -/
theorem exit_threshold (p c F Dr : ℝ) (h : c < p) :
    (p - c) * Dr - F ≤ 0 ↔ Dr ≤ F / (p - c) := by
  rw [le_div_iff₀ (by linarith : (0:ℝ) < p - c)]
  constructor <;> intro hh <;> linarith [hh]

/-- Exit worked example: F = 0.5 (p - c) D, s = 0.8, exit when a > 0.625,
    since 0.5 / 0.8 = 0.625. -/
theorem exit_example : (1 : ℚ) / 2 / (8 / 10) = 625 / 1000 := by norm_num

/-- Profit tax term is never negative, Definition 9: tau_c * max(Pi, 0) ≥ 0
    for tau_c ≥ 0. A firm with negative profit pays no profit tax. -/
theorem profit_tax_nonneg (tau Pi : ℝ) (h : 0 ≤ tau) :
    0 ≤ tau * max Pi 0 := mul_nonneg h (le_max_right Pi 0)

/-- Wage bill with old layer gone, Definition 10: if L_old = 0 then
    W = w_bar_s * L_support, not automatically zero. -/
theorem wage_bill_support_only (w ws Ls : ℝ) :
    w * 0 + ws * Ls = ws * Ls := by ring

/-- Adoption plateau floor, Definition 11 worked example:
    K_cap = 0.8, s = 0.8, residual floor 1 - 0.64 = 0.36. -/
theorem plateau_example : 1 - (8 : ℚ) / 10 * (8 / 10) = 36 / 100 := by norm_num

/-- Budget gap forces adjustment, Math result 4 algebra: if spending
    G + U*Pop is covered only by B_AI + B_other + Def (layer gone) and
    Gap = G + U*Pop - B_AI - B_other > 0, then Def ≥ Gap > 0:
    borrowing, or some other term must change. -/
theorem gap_forces_deficit (G U Pop BAI Bother Def : ℝ)
    (hbudget : G + U * Pop ≤ BAI + Bother + Def)
    (hgap : 0 < G + U * Pop - BAI - Bother) :
    G + U * Pop - BAI - Bother ≤ Def := by linarith

/-- Worked counterexample, section 5: G = 100, other revenue 200,
    layer gone, Gap = -100 is not > 0, so no adjustment is forced. -/
theorem gap_counterexample : (100 : ℚ) - 200 = -100 ∧ ¬ (0:ℚ) < -100 := by norm_num

/-- UBI is not entailed, Math result 5 instance: the budget identity
    G + U*Pop ≤ B_AI + B_other + Def has a solution with U = 0
    (G = 100, B_other = 200, Def = 0), so layer erosion alone
    does not imply U > 0. -/
theorem ubi_not_entailed_instance :
    (100 : ℚ) + 0 * 1000 ≤ 0 + 200 + 0 := by norm_num

/-- Logistic midpoint and 90 percent identities, Math result 6:
    1 / (1 + exp 0) = 1/2 and 1 / (1 + exp (-log 9)) = 9/10,
    which is why t90 - t0 = log 9 / r. -/
theorem logistic_midpoint : 1 / (1 + Real.exp 0) = 1 / 2 := by norm_num

theorem logistic_ninety : 1 / (1 + Real.exp (-Real.log 9)) = 9 / 10 := by
  rw [Real.exp_neg, Real.exp_log (by norm_num : (0:ℝ) < 9)]
  norm_num

/-- Overlapping brakes, Argument 11 illustration:
    max(75, 50) + 75 = 150, not the sequential 200. -/
theorem delay_overlap : max 75 50 + 75 = 150 ∧ 75 + 50 + 75 = 200 := by norm_num

/-- Constant waiting cost gives act-now-or-never, Model result 1:
    threshold (1 - delta) C with delta = 0.95: C = 300 gives 15,
    above w = 10 (wait); C = 100 gives 5, below w = 10 (act). -/
theorem delay_thresholds :
    (1 - (95 : ℚ) / 100) * 300 = 15 ∧ (1 - (95 : ℚ) / 100) * 100 = 5 ∧
    (5 : ℚ) < 10 ∧ (10 : ℚ) < 15 := by norm_num

/-- Adobe arithmetic correction, Reported result 2:
    6.76 / 1.13 = 676/113, increase 6.76 - 676/113 = 2197/2825 ≈ 0.78.
    Correction: formalization stated 88/113, Lean norm_num refuted it;
    exact value is 2197/2825. -/
theorem adobe_arithmetic :
    (676 : ℚ) / 100 / (113 / 100) = 676 / 113 ∧
    (676 : ℚ) / 100 - 676 / 113 = 2197 / 2825 := by norm_num
