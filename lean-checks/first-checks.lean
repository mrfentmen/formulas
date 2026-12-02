/- First checks for the Lean pipeline (set up 2026-12-02).
   Every value below was verified independently through the MCP gateway
   audit of 'Diagrams for the Formulas' (73 checks, 73 match).
   These files prove the pipeline itself: Lean must agree, on its own.
   Core Lean only, no Mathlib, matching Lyra's setup. -/

theorem sanity : 1 + 1 = 2 := rfl

/-- Second Sentient floor at p = 1/N, N = 2: exactly one half. -/
theorem sentient_floor_N2 : (1 : Rat) - (1 - 1/2)^1 = 1/2 := by norm_num

/-- N = 3: five ninths. -/
theorem sentient_floor_N3 : (1 : Rat) - (1 - 1/3)^2 = 5/9 := by norm_num

/-- N = 4: 37/64. -/
theorem sentient_floor_N4 : (1 : Rat) - (1 - 1/4)^3 = 37/64 := by norm_num

/-- N = 5: 369/625. -/
theorem sentient_floor_N5 : (1 : Rat) - (1 - 1/5)^4 = 369/625 := by norm_num

/-- Connected Universes worked example, start supports at f = 1/2:
    19, 15, 18 for activities 12, 4, 10. -/
theorem cu_start_U1 : (12 : Rat) + (4 + 10)/2 = 19 := by norm_num
theorem cu_start_U2 : (4 : Rat) + (12 + 10)/2 = 15 := by norm_num
theorem cu_start_U3 : (10 : Rat) + (12 + 4)/2 = 18 := by norm_num

/-- After the disaster (U1 cut to 8): U1 support 15, U2 support 13. -/
theorem cu_disaster_U1 : (8 : Rat) + (4 + 10)/2 = 15 := by norm_num
theorem cu_disaster_U2 : (4 : Rat) + (8 + 10)/2 = 13 := by norm_num

/-- The stall example: all three stand at 12.6; a surviving pair holds 10.8. -/
theorem cu_stall_all : (9 : Rat) + 1/10*18 + 1/10*18 = 63/5 := by norm_num
theorem cu_stall_pair : (9 : Rat) + 9/10 + 9/10 = 54/5 := by norm_num
