import Mathlib

/- Del's Theory: Time Is More Important Than Life.
   Lean proofs of derivations in Formalization 02.
   These prove the theorem from premises P1-P3 (temporal) and
   P1-P4 (modal corollary). They do not prove the premises:
   P2 is empirical, P3 is a declared bet, P4 is argued not observed.
   Open: break P1/P2 floor/P3/P4 as named in section 8. -/

/-- D1/D2 abstract form: B depends on A when B's times are a subset
    of A's times and A has a time outside B. Ranking is dependence
    one way and not the other. -/
theorem temporal_ranking_of_proper_subset (L T : Set ℝ)
    (hsub : L ⊆ T) (hex : ∃ t ∈ T, t ∉ L) :
    L ⊆ T ∧ ¬ T ⊆ L := by
  refine ⟨hsub, ?_⟩
  rintro hT
  obtain ⟨t, htT, htL⟩ := hex
  exact htL (hT htT)

/-- Lemma 1 interval form: a living interval has positive length. -/
theorem living_interval_positive (t0 t1 : ℝ) (h : t0 < t1) :
    0 < t1 - t0 := by linarith

/-- Limit case: zero length interval collapses to one point. -/
theorem zero_length_collapses (t0 t1 : ℝ) (h : t1 - t0 = 0) :
    t1 = t0 := by linarith

/-- Evidenced span arithmetic: 13.8 - 3.8 = 10.0 billion years. -/
theorem evidenced_span : (138 : ℚ) / 10 - 38 / 10 = 10 := by norm_num

/-- Lifeless share 10/13.8 = 50/69, between 72 and 73 percent.
    Formalization says approx 72.5 percent; exact fraction is 50/69. -/
theorem lifeless_share :
    (10 : ℚ) / (138 / 10) = 50 / 69 ∧
    (72 : ℚ) / 100 < 50 / 69 ∧ (50 : ℚ) / 69 < 73 / 100 := by
  refine ⟨?_, ?_, ?_⟩ <;> norm_num

/-- Life share at most 27.5 percent form: complement of 50/69 is 19/69,
    below 28 percent. -/
theorem life_share : 1 - (50 : ℚ) / 69 = 19 / 69 ∧ (19 : ℚ) / 69 < 28 / 100 := by
  constructor <;> norm_num

/-- Hard floor: first 0.15 billion years lifeless is positive measure,
    so complement nonempty in arithmetic form. -/
theorem hard_floor_positive : (0 : ℚ) < 15 / 100 ∧ (15 : ℚ) / 100 < 10 := by
  constructor <;> norm_num

/-- Modal corollary conditional form: if every life-world has time
    and some world has time without life, modal ranking holds.
    P4 is the second premise, argued not observed. -/
theorem modal_ranking_conditional {World : Type}
    (hasTime hasLife : World → Prop)
    (h1 : ∀ w, hasLife w → hasTime w)
    (h4 : ∃ w, hasTime w ∧ ¬ hasLife w) :
    (∀ w, hasLife w → hasTime w) ∧ ¬ (∀ w, hasTime w → hasLife w) := by
  refine ⟨h1, ?_⟩
  intro hall
  obtain ⟨w, ht, hl⟩ := h4
  exact hl (hall w ht)

/-- No collision with Connected Universes, logic form: time can depend
    on change while not depending on life. Both satisfied by a time
    with change and no life. -/
theorem no_collision_example :
    ∃ (time change life : Prop),
      (time → change) ∧ time ∧ change ∧ ¬ life := by
  exact ⟨True, True, False, fun h => h, trivial, trivial, fun h => h⟩
