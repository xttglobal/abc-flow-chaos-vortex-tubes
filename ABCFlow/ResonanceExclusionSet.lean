/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ResonanceNumerators
import ABCFlow.FrequencyExclusionLength
import ABCFlow.RationalGuardRotation

/-! A concrete open resonance exclusion with a finite measure budget. -/
set_option autoImplicit false
noncomputable section
open Set MeasureTheory
open scoped ENNReal

namespace ABCFlow.FrequencyExclusion

def resonanceRadius (η : ℝ) (q : ℕ) : ℝ :=
  η / ((q : ℝ)^2 * ((q : ℝ) + 1))

def resonanceCenter (q : ℕ) (p : ℤ) : ℝ :=
  2 * Real.pi * (p : ℝ) / (q : ℝ)

def excludedMode (N : ℕ) (η : ℝ) (q : ℕ) : Set ℝ :=
  ⋃ p ∈ numerators N q,
    Ioo (resonanceCenter q p - resonanceRadius η q)
      (resonanceCenter q p + resonanceRadius η q)

def excluded (N : ℕ) (η : ℝ) : Set ℝ :=
  ⋃ n : ℕ, excludedMode N η (n + 1)

def retained (N : ℕ) (η a b : ℝ) : Set ℝ :=
  Icc a b \ excluded N η

theorem excludedMode_open (N : ℕ) (η : ℝ) (q : ℕ) :
    IsOpen (excludedMode N η q) :=
  isOpen_iUnion (fun _ => isOpen_iUnion (fun _ => isOpen_Ioo))

theorem excluded_open (N : ℕ) (η : ℝ) : IsOpen (excluded N η) :=
  isOpen_iUnion (fun n => excludedMode_open N η (n + 1))

theorem retained_compact (N : ℕ) (η a b : ℝ) : IsCompact (retained N η a b) :=
  isCompact_Icc.diff (excluded_open N η)

theorem excludedMode_volume_le (N : ℕ) {η : ℝ} (hη : 0 ≤ η)
    {q : ℕ} (hq : 0 < q) :
    volume (excludedMode N η q) ≤
      ENNReal.ofReal ((2 * η * (2 * (N : ℝ) + 3)) / ((q : ℝ) * ((q : ℝ) + 1))) := by
  have hqR : (0 : ℝ) < q := by exact_mod_cast hq
  have hq1 : (q : ℝ) + 1 ≠ 0 := ne_of_gt (by positivity)
  have hr : 0 ≤ resonanceRadius η q := div_nonneg hη (by positivity)
  have hcard := numerators_card_real_le N q hq
  apply (volume_finite_equal_radius_intervals_le (numerators N q)
    (resonanceCenter q) hr).trans
  apply ENNReal.ofReal_le_ofReal
  calc
    ((numerators N q).card : ℝ) * (2 * resonanceRadius η q) ≤
        ((2 * (N : ℝ) + 3) * (q : ℝ)) * (2 * resonanceRadius η q) :=
      mul_le_mul_of_nonneg_right hcard (mul_nonneg (by norm_num) hr)
    _ = _ := by
      unfold resonanceRadius
      field_simp [hqR.ne', hq1]
      <;> ring

theorem excluded_volume_le (N : ℕ) {η : ℝ} (hη : 0 ≤ η) :
    volume (excluded N η) ≤ ENNReal.ofReal (2 * η * (2 * (N : ℝ) + 3)) := by
  apply volume_iUnion_le_of_reciprocal_successors (by positivity)
  intro n
  simpa only [Nat.succ_eq_add_one, Nat.cast_add, Nat.cast_one, add_assoc, one_add_one_eq_two] using
    excludedMode_volume_le N hη (Nat.succ_pos n)

theorem rational_guards_of_not_excluded {N : ℕ} {η ω : ℝ}
    (hω : |ω| ≤ (N : ℝ)) (hη : 0 < η) (hη1 : η < 1)
    (hout : ω ∉ excluded N η) : Cohomological.RationalGuards ω η := by
  intro q hq p
  by_contra hh
  have hnear := lt_of_not_ge hh
  have hp := numerator_mem_of_near_resonance hq hω hη hη1 hnear
  have hi : ω ∈ Ioo (resonanceCenter q p - resonanceRadius η q)
      (resonanceCenter q p + resonanceRadius η q) := by
    have ha := abs_lt.mp hnear
    constructor <;> dsimp [resonanceCenter, resonanceRadius] <;> linarith
  have hm : ω ∈ excludedMode N η q := mem_iUnion.mpr ⟨p, mem_iUnion.mpr ⟨hp, hi⟩⟩
  obtain ⟨n, hn⟩ := Nat.exists_eq_succ_of_ne_zero hq.ne'
  apply hout
  exact mem_iUnion.mpr ⟨n, by simpa only [hn, Nat.succ_eq_add_one] using hm⟩

end ABCFlow.FrequencyExclusion

