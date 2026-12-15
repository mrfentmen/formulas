import Mathlib

/- Del's Theory of Connected Universes: Lean proofs of the math results
   in Formalization 03 (canon-fixed, 2026-12-02).
   These prove derivations from the stated assumptions, not world truth.
   Open items named in the formalization and not proved here:
   O1 units/measurement of support, f, weights, theta (bookkeeping,
   not measured); O2 what a dot is; O3 what support is made of;
   O4 q unmeasured and unmeasurable from inside one bubble;
   O5 end variable max vs sup (vacuous inside this theory, N finite);
   O6 repairs R1-R5 choice owed by del; theta bound decision:
   f shrinks like 1/N or theta scales with total activity.
   The group condition GC_D is asserted of the real structure,
   not proved; only its consequences are proved below. -/

/-- Worked example, standing: activities 12, 4, 10, support own + half
    of the other two. Supports 19, 15, 18, all at or above theta = 14. -/
theorem cu_standing_supports :
    (12 : ℝ) + (4 + 10) / 2 = 19 ∧
    (4 : ℝ) + (12 + 10) / 2 = 15 ∧
    (10 : ℝ) + (12 + 4) / 2 = 18 := by norm_num

/-- Standing pair {1,3} alone sits at 17 and 16, above the line:
    the group condition fails in the standing state. -/
theorem cu_standing_pair :
    (12 : ℝ) + 10 / 2 = 17 ∧ (10 : ℝ) + 12 / 2 = 16 := by norm_num

/-- Disaster: Universe 1 activity 12 to 8. It stands at 15,
    Universe 2 drops to 13, below theta = 14, and falls first
    with its own activity untouched. -/
theorem cu_disaster :
    (8 : ℝ) + (4 + 10) / 2 = 15 ∧
    (4 : ℝ) + (8 + 10) / 2 = 13 ∧ (13 : ℝ) < 14 := by norm_num

/-- After Universe 2 falls: Universe 1 at 13 falls,
    Universe 3 stands at exactly 14, on the line. -/
theorem cu_second_fall :
    (8 : ℝ) + (0 + 10) / 2 = 13 ∧
    (10 : ℝ) + (8 + 0) / 2 = 14 := by norm_num

/-- Last universe alone: support 10, below the line.
    Alone is below the line. Terminal total activity 0. -/
theorem cu_last_alone :
    (10 : ℝ) + (0 + 0) / 2 = 10 ∧ (10 : ℝ) < 14 ∧
    (0 : ℝ) + 0 + 0 = 0 := by norm_num

/-- Step sizes in the worked example grow: falls remove 4, then 8, then 10.
    Fact about this example, not a theorem about every cascade. -/
theorem cu_step_sizes_grow : (4 : ℝ) < 8 ∧ (8 : ℝ) < 10 := by norm_num

/-- Stall example (Math result 5a): N = 3, A_i = 9, theta = 10,
    f = w = 0.1. All stand at 12.6; after one falls the pair
    sustains itself at 10.8. AL holds, GC_D fails. -/
theorem cu_stall :
    (9 : ℝ) + 0.1 * 18 + 0.1 * 18 = 12.6 ∧
    (9 : ℝ) + 0.9 + 0.9 = 10.8 ∧
    (9 : ℝ) < 10 ∧ (10 : ℝ) ≤ 10.8 := by norm_num

/-- Math result 5 counterexample numbers: theta = 10, A_1 = 15, A_2 = 5.
    Singleton {2} is below the line; A_1 is above it, so GC_D with
    damage on Universe 1 does not imply plain AL. -/
theorem cu_gc_not_al_numbers :
    (5 : ℝ) < 10 ∧ (10 : ℝ) < 15 := by norm_num

/-- Math result 6, slack and loss: a universe falls by support exactly
    when total losses pass its slack. Losses equal to slack leave it
    standing on the line. -/
theorem cu_slack_loss_clean (S theta loss : ℝ) :
    S - loss < theta ↔ S - theta < loss := by
  constructor <;> intro h <;> linarith

/-- Math result 1 core step, monotonicity: support only drops as the
    fallen set grows, so a universe below the line stays below it. -/
theorem cu_monotone_step (S S' theta : ℝ)
    (hdrop : S' ≤ S) (hfall : S < theta) : S' < theta := by linarith

/-- Math result 6a worked numbers: f = 0.1, activity about 10 each.
    N = 100 needs theta above 98; N = 1,000,000 needs theta
    above 999,998. The line must outrun the size of the group. -/
theorem cu_theta_bound_numbers :
    (0.1 : ℝ) * (1000 - 2 * 10) = 98 ∧
    (0.1 : ℝ) * (10000000 - 2 * 10) = 999998 := by norm_num

/-- Math result 9, idealized q model: expected completed steps
    E[K] = q + q^2 + ... + q^n = q (1 - q^n) / (1 - q), q ≠ 1.
    Idealized model only; the support cascade is deterministic. -/
theorem cu_expected_steps (q : ℝ) (hq : q ≠ 1) (n : ℕ) :
    ∑ k ∈ Finset.range n, q ^ (k + 1) = q * (1 - q ^ n) / (1 - q) := by
  induction n with
  | zero => rw [Finset.range_zero, Finset.sum_empty]; simp
  | succ n ih =>
    rw [Finset.sum_range_succ, ih]
    have h1 : (1 : ℝ) - q ≠ 0 := sub_ne_zero_of_ne (Ne.symm hq)
    field_simp [h1]
    ring

/-- Terminal condition arithmetic: total activity zero with every
    activity nonnegative forces every activity zero. No negative
    happening cancels a positive one. -/
theorem cu_terminal_total_zero (s : Finset ℕ) (A : ℕ → ℝ)
    (hA : ∀ i ∈ s, 0 ≤ A i)
    (hsum : ∑ i ∈ s, A i = 0) :
    ∀ i ∈ s, A i = 0 :=
  (Finset.sum_eq_zero_iff_of_nonneg hA).mp hsum

/-- Open O5 Case 2 arithmetic: end times 1 - 1/i climb toward 1;
    at i = 1000 the value is 0.999, below the supremum 1. -/
theorem cu_end_time_case2 :
    (1 : ℝ) - 1 / 1000 = 0.999 ∧ (0.999 : ℝ) < 1 := by norm_num
