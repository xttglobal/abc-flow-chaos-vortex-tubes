/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Data.Int.Interval
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! Finitely many numerators cover every resonance interval that
can meet the prescribed bounded frequency interval. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.FrequencyExclusion

def numerators (N q : ℕ) : Finset ℤ :=
  Finset.Icc (-(((N : ℤ) + 1) * (q : ℤ))) (((N : ℤ) + 1) * (q : ℤ))

theorem numerators_card_int (N q : ℕ) :
    ((numerators N q).card : ℤ) = 2 * ((N : ℤ) + 1) * (q : ℤ) + 1 := by
  have hR : 0 ≤ ((N : ℤ) + 1) * (q : ℤ) := by positivity
  have hends : -(((N : ℤ) + 1) * (q : ℤ)) ≤
      ((N : ℤ) + 1) * (q : ℤ) + 1 := by omega
  unfold numerators
  rw [Int.card_Icc_of_le _ _ hends]
  ring

theorem numerators_card_le (N q : ℕ) (hq : 0 < q) :
    (numerators N q).card ≤ (2 * N + 3) * q := by
  have hqZ : (1 : ℤ) ≤ (q : ℤ) := by exact_mod_cast (show 1 ≤ q by omega)
  have hi : ((numerators N q).card : ℤ) ≤ (2 * (N : ℤ) + 3) * (q : ℤ) := by
    rw [numerators_card_int]
    nlinarith
  exact_mod_cast hi

theorem numerators_card_real_le (N q : ℕ) (hq : 0 < q) :
    ((numerators N q).card : ℝ) ≤ (2 * (N : ℝ) + 3) * (q : ℝ) := by
  exact_mod_cast numerators_card_le N q hq

theorem resonance_radius_le {η : ℝ} (hη : 0 ≤ η) (q : ℕ) (hq : 0 < q) :
    η / ((q : ℝ)^2 * ((q : ℝ) + 1)) ≤ η := by
  have hqR : (1 : ℝ) ≤ (q : ℝ) := by exact_mod_cast (show 1 ≤ q by omega)
  have hsq : 1 ≤ (q : ℝ)^2 := by nlinarith [sq_nonneg ((q : ℝ) - 1)]
  have hden : 1 ≤ (q : ℝ)^2 * ((q : ℝ) + 1) := by
    calc
      1 ≤ 1 * ((q : ℝ) + 1) := by linarith
      _ ≤ (q : ℝ)^2 * ((q : ℝ) + 1) :=
        mul_le_mul_of_nonneg_right hsq (by positivity)
  apply (div_le_iff₀ (show 0 < (q : ℝ)^2 * ((q : ℝ) + 1) by linarith)).mpr
  simpa only [mul_one] using mul_le_mul_of_nonneg_left hden hη

theorem numerator_mem_of_near_resonance {N q : ℕ} {ω η : ℝ} {p : ℤ}
    (hq : 0 < q) (hω : |ω| ≤ (N : ℝ)) (hη : 0 < η) (hη1 : η < 1)
    (hnear : |ω - 2 * Real.pi * (p : ℝ) / (q : ℝ)| <
      η / ((q : ℝ)^2 * ((q : ℝ) + 1))) :
    p ∈ numerators N q := by
  have hqR : (0 : ℝ) < (q : ℝ) := by exact_mod_cast hq
  have hnear1 : |ω - 2 * Real.pi * (p : ℝ) / (q : ℝ)| < 1 :=
    (hnear.trans_le (resonance_radius_le hη.le q hq)).trans hη1
  have hc : |2 * Real.pi * (p : ℝ) / (q : ℝ)| < (N : ℝ) + 1 := by
    calc
      |2 * Real.pi * (p : ℝ) / (q : ℝ)| =
          |(2 * Real.pi * (p : ℝ) / (q : ℝ) - ω) + ω| := by congr 1; ring
      _ ≤ |2 * Real.pi * (p : ℝ) / (q : ℝ) - ω| + |ω| := abs_add_le _ _
      _ = |ω - 2 * Real.pi * (p : ℝ) / (q : ℝ)| + |ω| := by rw [abs_sub_comm]
      _ < 1 + (N : ℝ) := add_lt_add_of_lt_of_le hnear1 hω
      _ = (N : ℝ) + 1 := by ring
  have hpi : 0 < 2 * Real.pi := mul_pos (by norm_num) Real.pi_pos
  have he : |2 * Real.pi * (p : ℝ) / (q : ℝ)| =
      (2 * Real.pi) * |(p : ℝ)| / (q : ℝ) := by
    rw [abs_div, abs_mul, abs_of_pos hpi, abs_of_pos hqR]
  rw [he] at hc
  have hpScaled : (2 * Real.pi) * |(p : ℝ)| < ((N : ℝ) + 1) * (q : ℝ) :=
    (div_lt_iff₀ hqR).mp hc
  have hpi1 : 1 ≤ 2 * Real.pi := by linarith [Real.two_le_pi]
  have hpSmall : |(p : ℝ)| ≤ (2 * Real.pi) * |(p : ℝ)| := by
    simpa only [one_mul] using mul_le_mul_of_nonneg_right hpi1 (abs_nonneg (p : ℝ))
  have hpR : |(p : ℝ)| < ((N : ℝ) + 1) * (q : ℝ) := hpSmall.trans_lt hpScaled
  apply Finset.mem_Icc.mpr
  constructor
  · exact_mod_cast (abs_lt.mp hpR).1.le
  · exact_mod_cast (abs_lt.mp hpR).2.le

end ABCFlow.FrequencyExclusion

