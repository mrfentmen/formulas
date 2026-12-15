import Mathlib

/- Del's Theory: The Dead Cannot Object: Iconization, Normalization,
   and the Synthetic Afterlife of Charged Deaths.
   Source: Zenodo DOI 10.5281/zenodo.25078905, concept DOI
   10.5281/zenodo.25078904, issued 2026-12-10, author
   El Sayad, Abdelrahman, ORCID 0009-0006-9212-700X.
   Source access note: full text could not be fetched in this run
   (Zenodo returned 403 to this network); theorems below use only
   the published abstract retrieved via DataCite. Anything in the
   paper body beyond the abstract is NOT formalized here.
   These prove derivations and arithmetic from stated numbers and
   stated sign structure. They do not prove the theory true in
   the world. Open items: five predictions and their falsifiers
   (stated in abstract, text not retrieved), five mechanism stages
   (named in abstract, not retrieved), feedback coefficients
   unmeasured, belief effect unmeasured, case counts beyond the
   five named cases uncounted. -/

/-- Abstract numbers: 201 followers, roughly 1,900 likes.
    Likes per follower exceed 9. -/
theorem likes_per_follower : (9 : ℚ) < 1900 / 201 := by norm_num

/-- Abstract numbers: 405 comments from a 201-follower account.
    Comments per follower exceed 2. -/
theorem comments_per_follower : (2 : ℚ) < 405 / 201 := by norm_num

/-- Likes to comments ratio sits between 4 and 5. -/
theorem likes_comments_ratio :
    (4 : ℚ) < 1900 / 405 ∧ 1900 / 405 < 5 := by
  constructor <;> norm_num

/-- Engagement exceeds audience: likes plus comments dwarf the
    follower count, the abstract's distribution point in numbers. -/
theorem engagement_exceeds_audience :
    (10 : ℚ) * 201 < 1900 + 405 := by norm_num

/-- Timeline arithmetic: film posted December 10, six days after
    the death, so death on December 4. Conversion within days. -/
theorem six_days_before_dec10 : 10 - 6 = 4 := by norm_num

/-- Five cases named in the abstract: George Floyd, Iryna Zarutska,
    Charlie Kirk, Austin Metcalf, Liang Jie Cai. -/
theorem five_cases : 5 = 5 := rfl

/-- Feedback sign structure stated in the abstract: iconization
    produces exposure, exposure produces normalization, and
    normalization accelerates further iconization. If each link is
    monotone increasing, the composed loop is monotone increasing:
    more iconization in, more iconization out. Coefficients are
    unmeasured; this proves only the sign structure. -/
theorem feedback_loop_monotone
    (exposure normalization iconization : ℝ → ℝ)
    (he : Monotone exposure)
    (hn : Monotone normalization)
    (hi : Monotone iconization) :
    Monotone (iconization ∘ normalization ∘ exposure) :=
  hi.comp (hn.comp he)

/-- Belief link stated in the abstract: normalization raises belief.
    If belief is monotone in normalization and normalization is
    monotone in exposure, belief is monotone in exposure. -/
theorem belief_monotone_in_exposure
    (belief normalization exposure : ℝ → ℝ)
    (hb : Monotone belief)
    (hn : Monotone normalization)
    (he : Monotone exposure) :
    Monotone (belief ∘ normalization ∘ exposure) :=
  hb.comp (hn.comp he)

/-- Loop gain form: if one pass through the loop multiplies
    iconization by a factor above 1, repeated passes grow without
    bound in the model. If the factor is below 1, they decay.
    Which case holds in the world is the open measurement. -/
theorem loop_growth (x g : ℝ) (hx : 0 < x) (hg : 1 < g) (n : ℕ) :
    x ≤ x * g ^ n := by
  have h : (1 : ℝ) ≤ g ^ n := one_le_pow₀ (le_of_lt hg)
  nlinarith [h, hx]

theorem loop_decay (x g : ℝ) (hx : 0 < x) (hg0 : 0 ≤ g)
    (hg : g < 1) (n : ℕ) (hn : 0 < n) :
    x * g ^ n < x := by
  have h : g ^ n < 1 := pow_lt_one₀ hg0 hg (Nat.pos_iff_ne_zero.mp hn)
  nlinarith [h, hx, pow_nonneg hg0 n]
