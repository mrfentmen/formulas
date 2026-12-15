import Mathlib

/- Del's Theory: Time Is the Bottleneck.
   Lean proofs of the math results in Formalization 04.
   These prove the derivations from the stated assumptions.
   They do not prove the assumptions true in the world:
   serial depth d and latency floor lambda_floor(H) remain
   measurements owed (open items O1, O2 in the formalization). -/

/-- Serial floor: if every one of d dependent steps takes at least
    `floor` seconds, verification times are nonnegative, then
    T = Q + sum (lambda_i + nu_i) + V >= Q + V + d * floor.
    Parallel width does not enter: dependent steps cannot overlap. -/
theorem serial_floor (d : ℕ) (Q V floor : ℝ)
    (lam nu : ℕ → ℝ)
    (hlam : ∀ i, floor ≤ lam i)
    (hnu : ∀ i, 0 ≤ nu i) :
    Q + V + d * floor ≤
      Q + (∑ i ∈ Finset.range d, (lam i + nu i)) + V := by
  have hsum : (d : ℝ) * floor ≤ ∑ i ∈ Finset.range d, (lam i + nu i) := by
    have h := Finset.sum_le_sum (s := Finset.range d)
      (f := fun _ => floor) (g := fun i => lam i + nu i)
      (fun i _ => le_trans (hlam i) (le_add_of_nonneg_right (hnu i)))
    simpa [Finset.sum_const, nsmul_eq_mul] using h
  linarith

/-- Critical path worked instance: path sums 60 and 75, bound is 75. -/
theorem critical_path_example :
    max (20 + 30 + 10 : ℝ) (20 + 15 + 40) = 75 := by norm_num

/-- Worked instance: 50 serial steps at 20 seconds each is 1000 seconds. -/
theorem fifty_steps : (50 : ℝ) * 20 = 1000 := by norm_num

/-- Amdahl edge case alpha = 1: speedup is exactly 1 at any width. -/
theorem amdahl_alpha_one (W : ℝ) (hW : W ≠ 0) :
    1 / (1 + (1 - 1) / W) = 1 := by norm_num

/-- Amdahl edge case alpha = 0: speedup is exactly W, no finite ceiling. -/
theorem amdahl_alpha_zero (W : ℝ) (hW : W ≠ 0) :
    1 / (0 + (1 - 0) / W) = W := by field_simp

/-- Amdahl ceiling: for 0 < alpha < 1 and width W >= 1,
    S(W) <= 1 / alpha. Money buys width, not depth. -/
theorem amdahl_ceiling (alpha W : ℝ)
    (ha0 : 0 < alpha) (ha1 : alpha < 1) (hW : 1 ≤ W) :
    1 / (alpha + (1 - alpha) / W) ≤ 1 / alpha := by
  apply one_div_le_one_div_of_le ha0
  have h : 0 ≤ (1 - alpha) / W := by
    apply div_nonneg (by linarith) (by linarith)
  linarith

/-- Worked instance, equal work: alpha = 50/60, ceiling 6/5 = 1.2. -/
theorem amdahl_equal_work : 1 / ((50 : ℝ) / 60) = 6 / 5 := by norm_num

/-- Worked instance, unequal work: alpha = 1000/1050, ceiling 21/20 = 1.05.
    Counting steps instead of work would wrongly give 1.2. -/
theorem amdahl_unequal_work : 1 / ((1000 : ℝ) / 1050) = 21 / 20 := by norm_num

/-- Bandwidth bound: if a token needs M bytes read and bandwidth is at
    most BW bytes per second, time per token t with BW * t >= M
    satisfies t >= M / BW. -/
theorem bandwidth_bound (M BW t : ℝ)
    (hBW : 0 < BW) (h : M ≤ BW * t) :
    M / BW ≤ t := by
  rw [div_le_iff₀ hBW]
  linarith [h]

/-- Energy bound: same shape. Energy is the budget, time is the currency. -/
theorem energy_bound (E P t : ℝ)
    (hP : 0 < P) (h : E ≤ P * t) :
    E / P ≤ t := by
  rw [div_le_iff₀ hP]
  linarith [h]

/-- Worked illustration: 16 GB at 3 TB/s is 2/375 s per token lower bound,
    aggregate at most 375/2 = 187.5 tokens per second. -/
theorem bandwidth_example :
    (16 * 10^9 : ℝ) / (3 * 10^12) = 2 / 375 := by norm_num

theorem bandwidth_aggregate_example :
    (3 * 10^12 : ℝ) / (16 * 10^9) = 375 / 2 := by norm_num

/-- Worked illustration: 0.5 J per token at 700 W is 1/1400 s lower bound,
    aggregate at most 1400 tokens per second. Bandwidth binds first. -/
theorem energy_example : (0.5 : ℝ) / 700 = 1 / 1400 := by norm_num

theorem bandwidth_binds_first : (375 : ℝ) / 2 < 1400 := by norm_num

/-- KV cache worked instance, Llama 3.1 8B:
    2 * 32 layers * 8 KV heads * 128 head dim * 2 bytes = 131072 bytes. -/
theorem kv_cache_llama31_8b :
    2 * 32 * 8 * 128 * 2 = 131072 := by norm_num

/-- KV read at context 131072: about 16 GiB in the full-attention model. -/
theorem kv_read_example :
    131072 * 131072 = 17179869184 := by norm_num

/-- P1 worked example does not fit one fixed rate:
    360 to 240 in 5 years is a factor 2/3 per 5 years,
    so 10 years gives 360 * (2/3)^2 = 160, not 0 to 5. -/
theorem p1_example_misfit : (360 : ℝ) * (2 / 3) ^ 2 = 160 := by norm_num
