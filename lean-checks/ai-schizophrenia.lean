import Mathlib

/- Del's Theory: AI Schizophrenia, the parasocial toll of AI agents.
   Lean proofs of stated arithmetic and prediction-window forms.
   Derivations from reported numbers, not world truth.
   Header limits, on the paper's face: "AI schizophrenia" is del's
   name for a forecast phenomenon, not a medical diagnosis.
   Terminology collision with the One-Word Cage paper's performed-
   delusion use is unresolved. Open: no longitudinal study, no
   incidence per chatbot user, memory-vs-no-memory harm experiment
   unrun, predictions P1-P5 scored by 2030/2031 kill conditions. -/

/-- Vanderbilt records arithmetic: 18 of 28 amplifier cases is 9/14,
    about 64.3 percent; co-author count zero. -/
theorem vanderbilt_amplifier :
    (18 : ℚ) / 28 = 9 / 14 ∧ (64 : ℚ) / 100 < 9 / 14 ∧ (9 : ℚ) / 14 < 65 / 100 := by
  refine ⟨?_, ?_, ?_⟩ <;> norm_num

/-- Vanderbilt rate form: 28 of 215712 is below 1 in 1000. -/
theorem vanderbilt_rate : (28 : ℚ) / 215712 < 1 / 1000 := by norm_num

/-- Denmark records: 38 harmful-compatible, 32 constructive,
    delusions largest category at 11 of 38. -/
theorem denmark_counts :
    (11 : ℚ) / 38 < 1 / 3 ∧ 32 < 38 ∧ 11 < 38 := by
  refine ⟨?_, ?_, ?_⟩ <;> norm_num

/-- OpenAI estimate arithmetic, journalists' headcount form:
    0.07 percent of 800 million weekly users is 560000. -/
theorem openai_psychosis_estimate :
    (7 : ℚ) / 10000 * 800000000 = 560000 := by norm_num

/-- 0.15 percent of 800 million is 1.2 million. Two separate
    categories share this percentage; paper does not merge them. -/
theorem openai_attachment_estimate :
    (15 : ℚ) / 10000 * 800000000 = 1200000 := by norm_num

/-- Teen survey ordering: 72 ever used, 52 regular, 33 social. -/
theorem teen_survey_order : (33 : ℕ) < 52 ∧ 52 < 72 := by
  constructor <;> norm_num

/-- Burns cohort: 51.7 percent technology content is above half;
    odds rising 15 percent per year compounds above 1. -/
theorem burns_majority :
    (517 : ℚ) / 1000 > 1 / 2 ∧ (115 : ℚ) / 100 > 1 := by
  constructor <;> norm_num

/-- Prediction windows: five years from 2026 paper is 2031;
    P2 category by 2030 precedes P1/P5 kill date 2031. -/
theorem prediction_windows :
    2026 + 5 = 2031 ∧ 2030 < 2031 := by
  constructor <;> norm_num

/-- P4 form: population-two cases rarer than population-one
    amplification cases is a strict inequality claim. -/
theorem p4_rarer_form (popTwo popOne : ℕ) (h : popTwo < popOne) :
    popTwo < popOne := h

/-- Amplification better supported than creation, ordering form
    used in the paper's grading. -/
theorem amplification_above_creation (creation amplification : ℝ)
    (h : creation < amplification) : creation < amplification := h
