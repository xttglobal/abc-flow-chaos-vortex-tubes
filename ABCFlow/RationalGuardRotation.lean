/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ReducedAngleDivisor
import ABCFlow.RotationFrequencySet
import ABCFlow.FourierReality

/-! Rational resonance exclusions imply the actual uniform small-divisor bound. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Cohomological

def RationalGuards (ω η : ℝ) : Prop :=
  ∀ q : ℕ, 0 < q → ∀ p : ℤ,
    η / ((q : ℝ)^2 * ((q : ℝ) + 1)) ≤
      |ω - 2 * Real.pi * (p : ℝ) / (q : ℝ)|

theorem rational_guard_remainder {ω η : ℝ} (hg : RationalGuards ω η)
    {q : ℕ} (hq : 0 < q) (p : ℤ) :
    η ≤ 2 * (q : ℝ)^2 * |(q : ℝ) * ω - 2 * Real.pi * (p : ℝ)| := by
  have hqR : (0 : ℝ) < q := by exact_mod_cast hq
  have hq1 : (1 : ℝ) ≤ q := by exact_mod_cast (Nat.succ_le_iff.mpr hq)
  have hd : 0 < (q : ℝ)^2 * ((q : ℝ) + 1) := by positivity
  have hh := (div_le_iff₀ hd).mp (hg q hq p)
  have he : |(q : ℝ) * ω - 2 * Real.pi * (p : ℝ)| =
      (q : ℝ) * |ω - 2 * Real.pi * (p : ℝ) / (q : ℝ)| := by
    calc
      _ = |(q : ℝ) * (ω - 2 * Real.pi * (p : ℝ) / (q : ℝ))| := by
        congr 1
        field_simp
        <;> ring
      _ = _ := by rw [abs_mul, abs_of_pos hqR]
  calc
    η ≤ (q : ℝ) * ((q : ℝ) + 1) *
        |(q : ℝ) * ω - 2 * Real.pi * (p : ℝ)| := by
      rw [he]
      nlinarith [hh]
    _ ≤ 2 * (q : ℝ)^2 * |(q : ℝ) * ω - 2 * Real.pi * (p : ℝ)| := by
      apply mul_le_mul_of_nonneg_right _ (abs_nonneg _)
      nlinarith

theorem divisor_nat_lower_of_rational_guards {ω η : ℝ}
    (hg : RationalGuards ω η) {q : ℕ} (hq : 0 < q) :
    η ≤ Real.pi * (q : ℝ)^2 * ‖divisor ω (q : ℤ)‖ := by
  obtain ⟨p, hp⟩ := exists_reduced_angle ((q : ℝ) * ω)
  have ht := rational_guard_remainder hg hq p
  have hs := divisor_norm_lower_reduced (ω := ω) (k := (q : ℤ)) (p := p)
    (by simpa only [Int.cast_natCast] using hp)
  simp only [Int.cast_natCast] at hs
  have hmul : 2 * |(q : ℝ) * ω - 2 * Real.pi * (p : ℝ)| ≤
      ‖divisor ω (q : ℤ)‖ * Real.pi := by
    apply (div_le_iff₀ Real.pi_pos).mp
    simpa only [div_mul_eq_mul_div] using hs
  have hm := mul_le_mul_of_nonneg_left hmul (sq_nonneg (q : ℝ))
  nlinarith [ht, hm]

theorem divisor_norm_natAbs (ω : ℝ) (k : ℤ) :
    ‖divisor ω k‖ = ‖divisor ω (k.natAbs : ℤ)‖ := by
  cases k with
  | ofNat q => rfl
  | negSucc n =>
    change ‖divisor ω (-((n + 1 : ℕ) : ℤ))‖ =
      ‖divisor ω ((n + 1 : ℕ) : ℤ)‖
    rw [divisor_conj, Complex.norm_conj]

theorem rotationEstimate_of_rational_guards {ω η : ℝ} (hη : 0 < η)
    (hg : RationalGuards ω η) : RotationEstimate ω (Real.pi / η) := by
  apply (rotation_frequencies_iff (div_nonneg Real.pi_pos.le hη.le)).mp
  intro k hk
  have hq : 0 < k.natAbs := by
    exact Nat.pos_of_ne_zero (fun h => hk (Int.natAbs_eq_zero.mp h))
  have hb := divisor_nat_lower_of_rational_guards hg hq
  rw [← divisor_norm_natAbs] at hb
  have hh : (1 : ℝ) ≤ (Real.pi * (k.natAbs : ℝ)^2 * ‖divisor ω k‖) / η :=
    (le_div_iff₀ hη).mpr (by simpa only [one_mul] using hb)
  simpa only [one_mul, div_mul_eq_mul_div] using hh

end ABCFlow.Cohomological

