import Mathlib

/- Del's Theory of Why It Will Never Be Good Enough.
   Lean proofs of math results in Formalization 02.
   Derivations from stated assumptions, not world truth.
   Open: Phi/p/K per family and framing (O1,O2), defect spectrum
   measurement (O3), capability dimension (O4), cold-reviewer scope
   (O5), capability scale (O6), full apple test (O7), contradiction
   counting rule (O8), character analogy (O9), capable of
   satisfaction formula (O10), standing-pass tension (O11),
   repair error eta/nu measurement (O12).
   Precision correction: passed-work precision is 4/5, not 7/8;
   7/8 is the untouched-artifact case. -/

/-- Math result 1: if phi >= 1 and genuine findings G >= 0,
    total findings F = G + phi never reach 0. -/
theorem nge_fabrication_floor (G phi : ℝ) (hG : 0 ≤ G) (hphi : 1 ≤ phi) :
    0 < G + phi := by linarith

/-- Converse: phi = 0 and G = 0 gives a total clean pass F = 0. -/
theorem nge_clean_pass_possible : (0 : ℝ) + 0 = 0 := by norm_num

/-- Worked check: perfect artifact G = 0, loaded framing phi = 1, F = 1. -/
theorem nge_perfect_artifact_loaded : (0 : ℝ) + 1 = 1 := by norm_num

/-- Pilot estimate arithmetic: 4 of 6 families fabricated, 2 of 6 clean.
    Pilot estimate only, not a measurement. -/
theorem nge_pilot_fractions :
    (4 : ℚ) / 6 = 2 / 3 ∧ (2 : ℚ) / 6 = 1 / 3 := by norm_num

/-- Quota model worked checks, K = 8: F = max(G, K),
    fabricated = max(0, K - G). -/
theorem nge_quota_examples :
    max (4 : ℝ) 8 = 8 ∧ max (0 : ℝ) 8 = 8 ∧
    max (7 : ℝ) 8 = 8 ∧ max (9 : ℝ) 8 = 9 ∧
    max (0 : ℝ) (8 - 4) = 4 ∧ max (0 : ℝ) (8 - 0) = 8 ∧
    max (0 : ℝ) (8 - 7) = 1 ∧ max (0 : ℝ) (8 - 9) = 0 := by
  norm_num

/-- Quota model: genuine findings filling the quota fabricate nothing. -/
theorem nge_quota_no_fabrication (G K : ℝ) (h : K ≤ G) :
    max 0 (K - G) = 0 := by
  rw [max_eq_left]
  linarith

/-- Quota model floor: total findings never fall below K. -/
theorem nge_quota_floor (G K : ℝ) : K ≤ max G K := le_max_right G K

/-- Ratchet worked check, spectrum e(s) = 1 on depths 0 to 10:
    G_3 = 3, G_7 = 7, defect yield Delta G(3,7) = 4. -/
theorem nge_ratchet_worked : (7 : ℝ) - 3 = 4 := by norm_num

/-- Gap example: band (2,3] empty gives yield 0 despite deeper mass;
    extending to 11/2 catches half a unit from depth 5. -/
theorem nge_gap_example :
    (11 : ℚ) / 2 - 5 = 1 / 2 := by norm_num

/-- Math result 6: defect-free artifact with Phi = 0 passes at every
    capability. Route B does not apply; either-alone claim corrected. -/
theorem nge_defect_free_standing_pass (G phi : ℝ)
    (hG : G = 0) (hphi : phi = 0) : G + phi = 0 := by
  rw [hG, hphi]; norm_num

/-- Math result 8 worked rounds, g = 3, phi = 1, idealized mask:
    F_0 = 4, then F_n = 1 for n >= 1. Hidden burden B_3 = 7 uncounted. -/
theorem nge_mask_rounds :
    (3 : ℝ) + 1 = 4 ∧ (0 : ℝ) + 1 = 1 ∧ (10 : ℝ) - 3 = 7 := by
  norm_num

/-- Quota floor under same rounds, K = 8: F_0 = 8 and F_n = 8. -/
theorem nge_mask_quota_rounds :
    max (3 : ℝ) 8 = 8 ∧ max (0 : ℝ) 8 = 8 := by norm_num

/-- Repair error draft worked check, eta = 1/10, nu = 0, G_0 = 3:
    G_1 = 3/10, G_2 = 3/100. Gradual fall, not one jump. -/
theorem nge_repair_error_worked :
    (3 : ℚ) * (1 / 10) = 3 / 10 ∧ 3 * (1 / 10) ^ 2 = 3 / 100 := by
  norm_num

/-- Repair error with nu > 0: genuine findings never reach zero
    in one step from any nonnegative G, eta >= 0. -/
theorem nge_repair_nu_positive (eta G nu : ℝ)
    (heta : 0 ≤ eta) (hG : 0 ≤ G) (hnu : 0 < nu) :
    0 < eta * G + nu := by
  have h : 0 ≤ eta * G := mul_nonneg heta hG
  linarith

/-- Mean defect yield worked check: yields 4 and 0, mean 2. -/
theorem nge_mean_yield : ((4 : ℚ) + 0) / 2 = 2 := by norm_num

/-- Math result 10, precision corrected: passed at g1 = 3, reviewed
    at g2 = 7, genuine 4, phi 1, prec = 4/5. Not 7/8. -/
theorem nge_precision_passed_work :
    (4 : ℚ) / (4 + 1) = 4 / 5 := by norm_num

/-- Untouched artifact at g2 = 7: G = 7, prec = 7/8. Labelled case. -/
theorem nge_precision_untouched :
    (7 : ℚ) / (7 + 1) = 7 / 8 := by norm_num

/-- Round 0 precision at g = 3 is 3/4; later rounds prec = 0. -/
theorem nge_precision_rounds :
    (3 : ℚ) / (3 + 1) = 3 / 4 ∧ (0 : ℚ) / (0 + 1) = 0 := by norm_num

/-- Precision bounds: genuine share lies in [0,1] for G, phi >= 0
    with positive total. -/
theorem nge_precision_bounds (G phi : ℝ)
    (hG : 0 ≤ G) (hphi : 0 ≤ phi) (htot : 0 < G + phi) :
    0 ≤ G / (G + phi) ∧ G / (G + phi) ≤ 1 := by
  constructor
  · exact div_nonneg hG (le_of_lt htot)
  · rw [div_le_one htot]; linarith

/-- Asymmetry worked check under nested model: later reviewer finds
    4 in old work, earlier finds 0 in new work, 4 > 0. -/
theorem nge_asymmetry_worked : (0 : ℝ) < 4 := by norm_num

/-- Existential ratchet worked check: density 1/(1+s)^2, new mass
    from depth 2 to 3 is 1/3 - 1/4 = 1/12 by antiderivative values. -/
theorem nge_density_band_mass :
    (1 : ℚ) / (1 + 2) - 1 / (1 + 3) = 1 / 12 := by norm_num
