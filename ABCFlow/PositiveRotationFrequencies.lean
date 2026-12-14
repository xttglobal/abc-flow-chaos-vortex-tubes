/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ResonanceExclusionSet

/-! Every nonempty real interval contains a positive compact uniform
small-divisor frequency set, with an explicit retained length bound. -/
set_option autoImplicit false
noncomputable section
open Set MeasureTheory
open scoped ENNReal

namespace ABCFlow.FrequencyExclusion

def intervalReserve (N : ℕ) (a b : ℝ) : ℝ :=
  (b - a) / (4 * (2 * (N : ℝ) + 3))

theorem interval_reserve_bounds (N : ℕ) {a b : ℝ} (hab : a < b)
    (ha : -(N : ℝ) ≤ a) (hb : b ≤ (N : ℝ)) :
    0 < intervalReserve N a b ∧ intervalReserve N a b < 1 := by
  have hd : 0 < 4 * (2 * (N : ℝ) + 3) := by positivity
  constructor
  · exact div_pos (sub_pos.mpr hab) hd
  · apply (div_lt_iff₀ hd).mpr
    have hn : (0 : ℝ) ≤ N := Nat.cast_nonneg N
    linarith

theorem interval_reserve_budget (N : ℕ) (a b : ℝ) :
    2 * intervalReserve N a b * (2 * (N : ℝ) + 3) = (b - a) / 2 := by
  have hd : 2 * (N : ℝ) + 3 ≠ 0 := ne_of_gt (by positivity)
  unfold intervalReserve
  field_simp [hd]
  <;> ring

theorem volume_interval_diff_ge_half {a b : ℝ} (hab : a < b) {B : Set ℝ}
    (hB : volume B ≤ ENNReal.ofReal ((b - a) / 2)) :
    ENNReal.ofReal ((b - a) / 2) ≤ volume (Icc a b \ B) := by
  have hhalf : 0 ≤ (b - a) / 2 := by linarith
  have hi : volume (Icc a b ∩ B) ≤ ENNReal.ofReal ((b - a) / 2) :=
    (measure_mono inter_subset_right).trans hB
  have hadd : volume (Icc a b) ≤
      ENNReal.ofReal ((b - a) / 2) + volume (Icc a b \ B) :=
    (measure_le_inter_add_sdiff volume (Icc a b) B).trans (add_le_add hi le_rfl)
  have hsub : volume (Icc a b) - ENNReal.ofReal ((b - a) / 2) ≤
      volume (Icc a b \ B) := tsub_le_iff_left.mpr hadd
  rw [Real.volume_Icc] at hsub
  calc
    ENNReal.ofReal ((b - a) / 2) =
        ENNReal.ofReal (b - a) - ENNReal.ofReal ((b - a) / 2) := by
      rw [← ENNReal.ofReal_sub (b - a) hhalf]
      congr 1
      ring
    _ ≤ _ := hsub

theorem retained_interval_volume (N : ℕ) {a b : ℝ} (hab : a < b) :
    ENNReal.ofReal ((b - a) / 2) ≤ volume (retained N (intervalReserve N a b) a b) := by
  apply volume_interval_diff_ge_half hab
  have hη : 0 ≤ intervalReserve N a b :=
    div_nonneg (sub_nonneg.mpr hab.le) (by positivity)
  simpa only [interval_reserve_budget] using excluded_volume_le N hη

theorem retained_interval_rotation (N : ℕ) {a b : ℝ} (hab : a < b)
    (ha : -(N : ℝ) ≤ a) (hb : b ≤ (N : ℝ)) {ω : ℝ}
    (hω : ω ∈ retained N (intervalReserve N a b) a b) :
    Cohomological.RotationEstimate ω (Real.pi / intervalReserve N a b) := by
  have hη := interval_reserve_bounds N hab ha hb
  apply Cohomological.rotationEstimate_of_rational_guards hη.1
  exact rational_guards_of_not_excluded
    (abs_le.mpr ⟨ha.trans hω.1.1, hω.1.2.trans hb⟩) hη.1 hη.2 hω.2

end ABCFlow.FrequencyExclusion

namespace ABCFlow.Cohomological
open FrequencyExclusion

theorem exists_compact_rotation_estimates_Icc {a b : ℝ} (hab : a < b) :
    ∃ (C : ℝ) (Ω : Set ℝ), 0 < C ∧ IsCompact Ω ∧ Ω ⊆ Icc a b ∧
      ENNReal.ofReal ((b - a) / 2) ≤ volume Ω ∧
      ∀ ω ∈ Ω, RotationEstimate ω C := by
  obtain ⟨N, hN⟩ := exists_nat_gt (max (-a) b)
  have ha : -(N : ℝ) ≤ a := by
    have hh := (le_max_left (-a) b).trans hN.le
    linarith
  have hb : b ≤ (N : ℝ) := (le_max_right (-a) b).trans hN.le
  have hη := interval_reserve_bounds N hab ha hb
  refine ⟨Real.pi / intervalReserve N a b, retained N (intervalReserve N a b) a b,
    div_pos Real.pi_pos hη.1, retained_compact _ _ _ _,
    (fun _ hω => hω.1), retained_interval_volume N hab, ?_⟩
  intro ω hω
  exact retained_interval_rotation N hab ha hb hω

theorem exists_compact_rotation_estimates {a b : ℝ} (hab : a < b) :
    ∃ (C : ℝ) (Ω : Set ℝ), 0 < C ∧ IsCompact Ω ∧ Ω ⊆ Ioo a b ∧
      0 < volume Ω ∧ ENNReal.ofReal ((b - a) / 6) ≤ volume Ω ∧
      ∀ ω ∈ Ω, RotationEstimate ω C := by
  let a' : ℝ := (2 * a + b) / 3
  let b' : ℝ := (a + 2 * b) / 3
  have hleft : a < a' := by dsimp [a']; linarith
  have hmid : a' < b' := by dsimp [a', b']; linarith
  have hright : b' < b := by dsimp [b']; linarith
  obtain ⟨C, Ω, hC, hc, hΩ, hv, hr⟩ := exists_compact_rotation_estimates_Icc hmid
  have he : (b' - a') / 2 = (b - a) / 6 := by dsimp [a', b']; ring
  rw [he] at hv
  refine ⟨C, Ω, hC, hc, ?_, ?_, hv, hr⟩
  · intro ω hω
    exact ⟨hleft.trans_le (hΩ hω).1, (hΩ hω).2.trans_lt hright⟩
  · exact (ENNReal.ofReal_pos.mpr (div_pos (sub_pos.mpr hab) (by norm_num))).trans_le hv

end ABCFlow.Cohomological

