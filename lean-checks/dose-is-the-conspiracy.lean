import Mathlib

/- The Dose Is the Conspiracy: Lean proofs of the dose arithmetic.
   Label: 5 mL contains promethazine 6.25 mg and codeine 10 mg;
   maximum 30 mL in 24 hours. These prove arithmetic from the label
   concentrations, not clinical thresholds. No threshold for
   delirium, dependence, or B12 psychosis is claimed or proved. -/

/-- Concentrations: promethazine 6.25 mg per 5 mL is 5/4 mg per mL;
    codeine 10 mg per 5 mL is 2 mg per mL. -/
theorem dose_concentrations :
    (25 : ℚ) / 4 / 5 = 5 / 4 ∧ (10 : ℚ) / 5 = 2 := by norm_num

/-- Label daily maximum, 30 mL: promethazine 37.5 mg, codeine 60 mg. -/
theorem dose_label_max :
    (5 : ℚ) / 4 * 30 = 75 / 2 ∧ (2 : ℚ) * 30 = 60 := by norm_num

/-- Four ounces, 118 mL: promethazine 147.5 mg, codeine 236 mg. -/
theorem dose_four_ounces :
    (5 : ℚ) / 4 * 118 = 295 / 2 ∧ (2 : ℚ) * 118 = 236 := by norm_num

/-- Four ounces against the label: 118/5 = 23.6 single doses,
    118/30 is between 3 and 4 daily maxima. -/
theorem dose_four_ounces_multiples :
    (118 : ℚ) / 5 = 118 / 5 ∧ 3 < (118 : ℚ) / 30 ∧ (118 : ℚ) / 30 < 4 := by
  norm_num

/-- One pint, 473 mL: promethazine 591.25 mg, codeine 946 mg. -/
theorem dose_one_pint :
    (5 : ℚ) / 4 * 473 = 2365 / 4 ∧ (2 : ℚ) * 473 = 946 := by norm_num

/-- One pint is between 15 and 16 daily maxima. -/
theorem dose_one_pint_multiple :
    15 < (473 : ℚ) / 30 ∧ (473 : ℚ) / 30 < 16 := by norm_num

/-- Two pints, 946 mL: promethazine 1182.5 mg, codeine 1892 mg. -/
theorem dose_two_pints :
    (5 : ℚ) / 4 * 946 = 2365 / 2 ∧ (2 : ℚ) * 946 = 1892 := by norm_num

/-- Chlorpromazine equivalence at one tenth strength:
    four ounces gives 14.75 mg equivalent, below 100;
    two pints gives 118.25 mg equivalent, above 100. -/
theorem dose_equivalence :
    (295 : ℚ) / 2 / 10 = 59 / 4 ∧ (59 : ℚ) / 4 < 100 ∧
    (2365 : ℚ) / 2 / 10 = 473 / 4 ∧ (100 : ℚ) < 473 / 4 := by norm_num

/-- Crossing volume: equivalent E(V) = V/8 reaches 100 mg
    exactly at V = 800 mL, about 1.69 pints. -/
theorem dose_crossing (V : ℚ) : V / 8 ≥ 100 ↔ V ≥ 800 := by
  constructor <;> intro h <;> linarith

/-- Delirium series rate: 33 of 78 is between 42 and 43 percent. -/
theorem dose_delirium_rate :
    (42 : ℚ) / 100 < 33 / 78 ∧ (33 : ℚ) / 78 < 43 / 100 := by norm_num

/-- Codeine aggression study dose against a four ounce cup:
    236 mg is more than four times 50 mg and less than five times. -/
theorem dose_codeine_multiple :
    4 * (50 : ℚ) < 236 ∧ (236 : ℚ) < 5 * 50 := by norm_num

/-- Monotonicity: more volume, more of both drugs. -/
theorem dose_monotone (V W : ℚ) (h : V ≤ W) :
    (5 : ℚ) / 4 * V ≤ 5 / 4 * W ∧ (2 : ℚ) * V ≤ 2 * W := by
  constructor <;> linarith
