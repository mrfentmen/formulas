import Mathlib

/- Del's Theory: AI Wouldn't Be This Good Without User Data.
   Arithmetic only: scale ratios, release gap, cost ratio,
   benchmark gain. The user-data share U is undisclosed by both
   companies and is not proved here. -/

/-- Fine tuning volume against pretraining: 10^7 / 10^13 = 10^-6. -/
theorem userdata_sft_ratio :
    (10 : ℚ) ^ 7 / 10 ^ 13 = 1 / 10 ^ 6 := by norm_num

/-- Preference volume against pretraining: 10^6 / 10^13 = 10^-7. -/
theorem userdata_pref_ratio :
    (10 : ℚ) ^ 6 / 10 ^ 13 = 1 / 10 ^ 7 := by norm_num

/-- Release gap: Astra December 11, DeepSeek 1214 December 14. -/
theorem userdata_release_gap : 14 - 11 = 3 := by norm_num

/-- Cost ratio: 49.98 / 4.40 is between 11 and 12. -/
theorem userdata_cost_ratio :
    11 < (4998 : ℚ) / 440 ∧ (4998 : ℚ) / 440 < 12 := by norm_num

/-- DeepSeek gain: 61.1 - 39.2 = 21.9 points. -/
theorem userdata_deepseek_gain :
    (611 : ℚ) / 10 - 392 / 10 = 219 / 10 := by norm_num

/-- Relative gain: 21.9 / 39.2 is between 55 and 56 percent. -/
theorem userdata_deepseek_relative :
    (55 : ℚ) / 100 < 219 / 392 ∧ (219 : ℚ) / 392 < 56 / 100 := by norm_num

/-- Astra score above DeepSeek 1214 on Terminal-Bench 4.1. -/
theorem userdata_score_order : (611 : ℚ) / 10 < 673 / 10 := by norm_num

/-- The undisclosed share U lies between 0 and 1 by definition;
    nothing here fixes its value. -/
theorem userdata_share_bounds (U : ℚ) (h0 : 0 ≤ U) (h1 : U ≤ 1) :
    0 ≤ U ∧ U ≤ 1 := ⟨h0, h1⟩
