import Mathlib

/- Del's Theory: The Split Decision Bottleneck.
   Lean proofs of the stated arithmetic in the paper.
   These prove derivations from the stated assumptions
   (a sequential chain, cost C = N * T, deadline D).
   They do not prove world truth: latency budgets, benchmark
   results, and Predictions 1-3 are empirical and open.
   Open items named in the paper: whether a fifth escape exists,
   whether live-clock results replicate, and the kill conditions. -/

/-- Result 1 (Definitional): if deadline D is shorter than chain cost
    N * T, the chain cannot finish inside the deadline. -/
theorem deadline_miss (N T D : ℝ) (h : D < N * T) : ¬ N * T ≤ D :=
  not_le_of_gt h

/-- The chain fits only if N * T ≤ D; equivalently N ≤ D / T for T > 0. -/
theorem chain_fits_iff (N T D : ℝ) (hT : 0 < T) :
    N * T ≤ D ↔ N ≤ D / T := by
  rw [le_div_iff₀ hT]

/-- Deeper chain, later action: cost is monotone in N for T ≥ 0. -/
theorem cost_mono_steps (N₁ N₂ T : ℝ) (hT : 0 ≤ T) (h : N₁ ≤ N₂) :
    N₁ * T ≤ N₂ * T :=
  mul_le_mul_of_nonneg_right h hT

/-- Faster steps help in proportion: cost is monotone in T for N ≥ 0. -/
theorem cost_mono_step_time (N T₁ T₂ : ℝ) (hN : 0 ≤ N) (h : T₁ ≤ T₂) :
    N * T₁ ≤ N * T₂ :=
  mul_le_mul_of_nonneg_left h hN

/-- Worked instance: twenty steps at a quarter second each cost
    five seconds before the first action. -/
theorem twenty_steps : (20 : ℝ) * (1 / 4) = 5 := by norm_num

/-- Worked instance: a car at about 27 metres per second travels
    about 135 metres during a five second deliberation. -/
theorem car_blind_distance : (27 : ℝ) * 5 = 135 := by norm_num

/-- Worked instance: 200 milliseconds at 27 metres per second
    is 27/5 metres, about five and a half metres. -/
theorem car_200ms : (27 : ℝ) * (200 / 1000) = 27 / 5 := by norm_num

/-- Budget gap: 19 seconds per response is more than 60 times
    a 300 millisecond driving loop. -/
theorem gap_driving_low : (60 : ℝ) < 19 / (300 / 1000) := by norm_num

/-- Budget gap: 19 seconds is 190 times a 100 millisecond loop. -/
theorem gap_driving_high : (19 : ℝ) / (100 / 1000) = 190 := by norm_num

/-- Budget gap: 19 seconds is 19,000 times a one millisecond robot loop. -/
theorem gap_robot_loop : (19 : ℝ) / (1 / 1000) = 19000 := by norm_num

/-- Counter-evidence bound: speculative decoding at 2 to 3 times
    does not bridge a 60 times budget gap. -/
theorem speculation_not_enough : (3 : ℝ) < 60 := by norm_num

/-- Result 2 (Conditional), logic form: if every working answer to a
    hard deadline is one of the four escapes, and each escape removes
    reasoning from the moment, then every working answer removes
    reasoning from the moment. A fifth escape breaks the premise. -/
theorem escapes_confirm {System : Type*} (works removes : System → Prop)
    (h : ∀ s, works s → removes s) (s : System) (hs : works s) :
    removes s :=
  h s hs

/-- Simultaneity form, added v3: parallel think-and-act costs the
    maximum of thinking and moving time; sequential chain-then-act
    costs the sum. Parallel never costs more, and costs strictly
    less whenever both take positive time. -/
theorem split_parallel_le_sequential (think move : ℚ)
    (ht : 0 ≤ think) (hm : 0 ≤ move) :
    max think move ≤ think + move := by
  rcases le_total think move with h | h <;> simp [max_eq_right h, max_eq_left h] <;> linarith

theorem split_parallel_lt_sequential (think move : ℚ)
    (ht : 0 < think) (hm : 0 < move) :
    max think move < think + move := by
  rcases le_total think move with h | h <;> simp [max_eq_right h, max_eq_left h] <;> linarith

/-- Deadline consequence: a deadline that fits the parallel cost
    can still miss the sequential cost. Witness: think 3, move 3,
    deadline 4. -/
theorem split_deadline_witness :
    max (3 : ℚ) 3 ≤ 4 ∧ ¬ ((3 : ℚ) + 3 ≤ 4) := by norm_num
