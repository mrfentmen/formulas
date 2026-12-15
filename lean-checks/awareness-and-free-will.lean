import Mathlib

/- Del's Theory: Awareness and Free Will Unlock Between Four and Seven.
   Formalization: The Sentience-Consciousness Helix.
   Del's plain equation, in his exact wording:
   Healthy womb + healthy pregnancy + loving mother and father
   + surroundings, over time = awareness and free will at some
   point through time.
   This file formalizes only bounds and inequalities around that
   equation. It does not tidy the wording. P is measured separately
   by care actually received, whoever provides it.
   These prove derivations from the stated assumptions, not world
   truth. Open items: calibration, parameter estimation,
   preregistration, empirical validation, conception-clock test,
   coupling model comparison, and scale anchors are all owed. -/

/-- Free will expression F = Fmax * C / (C + theta).
    At C = theta, F is half of Fmax. -/
theorem free_will_half (Fmax theta : ℝ) (htheta : theta ≠ 0) :
    Fmax * theta / (theta + theta) = Fmax / 2 := by
  rw [show theta + theta = 2 * theta by ring]
  field_simp
  ring

/-- F is nonnegative for Fmax, C, theta nonnegative with C + theta > 0. -/
theorem free_will_nonneg (Fmax C theta : ℝ)
    (hF : 0 ≤ Fmax) (hC : 0 ≤ C) (htot : 0 < C + theta) :
    0 ≤ Fmax * C / (C + theta) :=
  div_nonneg (mul_nonneg hF hC) (le_of_lt htot)

/-- F stays below Fmax when theta > 0 and C ≥ 0, Fmax > 0:
    Fmax is an asymptote, not an attainable ceiling. -/
theorem free_will_below_max (Fmax C theta : ℝ)
    (hF : 0 < Fmax) (hC : 0 ≤ C) (htheta : 0 < theta) :
    Fmax * C / (C + theta) < Fmax := by
  rw [div_lt_iff₀ (by linarith : (0:ℝ) < C + theta)]
  nlinarith [mul_pos hF htheta]

/-- Attainable maximum at C = Kc is below Fmax, same bound. -/
theorem attainable_below_max (Fmax Kc theta : ℝ)
    (hF : 0 < Fmax) (hK : 0 ≤ Kc) (htheta : 0 < theta) :
    Fmax * Kc / (Kc + theta) < Fmax :=
  free_will_below_max Fmax Kc theta hF hK htheta

/-- F grows with C: for theta > 0, larger C gives larger F.
    Expression growing freer as knowing grows. -/
theorem free_will_mono (Fmax C₁ C₂ theta : ℝ)
    (hF : 0 ≤ Fmax) (htheta : 0 < theta)
    (h1 : 0 ≤ C₁) (h : C₁ ≤ C₂) :
    Fmax * C₁ / (C₁ + theta) ≤ Fmax * C₂ / (C₂ + theta) := by
  have hpos1 : (0:ℝ) < C₁ + theta := by linarith
  have hpos2 : (0:ℝ) < C₂ + theta := by linarith
  rw [div_le_div_iff hpos1 hpos2]
  nlinarith [mul_le_mul_of_nonneg_left h hF,
    mul_nonneg hF (le_of_lt htheta)]

/-- Threshold theta lies strictly between zero and one,
    on the normalized C scale with Kc = 1. -/
theorem theta_bounds (theta : ℝ) (h0 : 0 < theta) (h1 : theta < 1) :
    0 < theta ∧ theta < 1 := ⟨h0, h1⟩

/-- Ceiling factor: at S = Ks the growth factor (1 - S / Ks) is zero,
    so growth slows to zero at the ceiling. -/
theorem ceiling_factor_zero (Ks : ℝ) (hKs : Ks ≠ 0) :
    1 - Ks / Ks = 0 := by field_simp

/-- Below the ceiling the growth factor is positive. -/
theorem ceiling_factor_pos (S Ks : ℝ) (hKs : 0 < Ks) (hS : S < Ks) :
    0 < 1 - S / Ks := by
  rw [sub_pos, div_lt_one hKs]; exact hS

/-- Strand growth sign: with clock speed v ≥ 0, nonnegative growth
    bracket, and S at or below ceiling Ks, dS/dt ≥ 0.
    Strands grow rather than decline under ordinary conditions. -/
theorem strand_growth_nonneg (v bracket S Ks : ℝ)
    (hv : 0 ≤ v) (hb : 0 ≤ bracket) (hKs : 0 < Ks) (hS : S ≤ Ks) :
    0 ≤ v * bracket * (1 - S / Ks) := by
  apply mul_nonneg (mul_nonneg hv hb)
  rw [sub_nonneg, div_le_one hKs]; exact hS

/-- Clock monotonicity, assumption form: if f is nondecreasing in
    each input and one child's inputs are each at least another's,
    clock speed is at least as high. No single input guarantees
    an early crossing; this is ordering only. -/
theorem clock_mono {f : ℝ → ℝ → ℝ → ℝ → ℝ}
    (hf : ∀ W₁ W₂ G P E, W₁ ≤ W₂ → f W₁ G P E ≤ f W₂ G P E)
    (W₁ W₂ G P E : ℝ) (h : W₁ ≤ W₂) :
    f W₁ G P E ≤ f W₂ G P E :=
  hf W₁ W₂ G P E h

/-- Rungs held are monotone in age: a rung crossed by time t₁
    is still held at any later t₂. Levels are per rung. -/
theorem rung_held_mono (tau t₁ t₂ : ℝ) (h1 : tau ≤ t₁) (h2 : t₁ ≤ t₂) :
    tau ≤ t₂ := le_trans h1 h2

/-- Preterm check arithmetic: due-date-corrected age is chronological
    age minus weeks born early, so a preterm baby has less corrected
    age at the same birthday age. Whether corrected age predicts
    rung timing better is the empirical test, not proved here. -/
theorem corrected_age_less (age weeksEarly : ℝ) (h : 0 < weeksEarly) :
    age - weeksEarly < age := by linarith

/-- Starting conditions bounds as stated: 0 < Sb ≤ 1 at birth. -/
theorem start_s_bounds (Sb : ℝ) (h0 : 0 < Sb) (h1 : Sb ≤ 1) :
    0 < Sb ∧ Sb ≤ 1 := ⟨h0, h1⟩
