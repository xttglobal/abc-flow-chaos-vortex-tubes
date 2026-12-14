/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.AnnularAffineBounds
import ABCFlow.PerfectRotationFrequencies

/-! Quantitative admissible frequencies on the full annular center window.
The divisor-budget numerator is independent of the annular scale. -/
set_option autoImplicit false
noncomputable section
open Set MeasureTheory
open scoped ENNReal

namespace ABCFlow.Annular
open Cohomological FrequencyExclusion

def frequencyLower (α τ t : ℝ) : ℝ := α + min τ (4 * τ) * t^4
def frequencyUpper (α τ t : ℝ) : ℝ := α + max τ (4 * τ) * t^4
def frequencyBudget (N : ℕ) (τ : ℝ) : ℝ :=
  4 * Real.pi * (2 * (N : ℝ) + 3) / (3 * |τ|)

theorem frequency_window_length (α τ t : ℝ) :
    frequencyUpper α τ t - frequencyLower α τ t = 3 * |τ| * t^4 := by
  by_cases hτ : 0 ≤ τ
  · have hle : τ ≤ 4 * τ := by linarith
    simp only [frequencyUpper, frequencyLower, max_eq_right hle, min_eq_left hle,
      abs_of_nonneg hτ]
    ring
  · have hneg : τ < 0 := lt_of_not_ge hτ
    have hle : 4 * τ ≤ τ := by linarith
    simp only [frequencyUpper, frequencyLower, max_eq_left hle, min_eq_right hle,
      abs_of_neg hneg]
    ring

theorem frequency_window_ordered {α τ t : ℝ} (hτ : τ ≠ 0) (ht : 0 < t) :
    frequencyLower α τ t < frequencyUpper α τ t := by
  apply sub_pos.mp
  rw [frequency_window_length]
  exact mul_pos (mul_pos (by norm_num) (abs_pos.mpr hτ)) (pow_pos ht 4)

private theorem frequency_endpoint_abs {α τ t a : ℝ}
    (ht : 0 ≤ t) (ht1 : t ≤ 1) (ha : |a| ≤ 4 * |τ|) :
    |α + a * t^4| ≤ |α| + 4 * |τ| := by
  have ht4 : t^4 ≤ 1 := pow_le_one₀ ht ht1
  calc
    |α + a * t^4| ≤ |α| + |a * t^4| := abs_add_le _ _
    _ = |α| + |a| * t^4 := by rw [abs_mul, abs_of_nonneg (pow_nonneg ht 4)]
    _ ≤ |α| + (4 * |τ|) * 1 :=
      add_le_add (le_refl _) (mul_le_mul ha ht4 (pow_nonneg ht 4) (by positivity))
    _ = |α| + 4 * |τ| := by ring

theorem frequency_window_integer_bounds {α τ t : ℝ} {N : ℕ}
    (ht : 0 ≤ t) (ht1 : t ≤ 1) (hN : |α| + 4 * |τ| ≤ (N : ℝ)) :
    -(N : ℝ) ≤ frequencyLower α τ t ∧ frequencyUpper α τ t ≤ (N : ℝ) := by
  have hlow : -4 * |τ| ≤ min τ (4 * τ) := by
    apply le_min <;> linarith [neg_abs_le τ, abs_nonneg τ]
  have hupp : max τ (4 * τ) ≤ 4 * |τ| := by
    apply max_le <;> linarith [le_abs_self τ, abs_nonneg τ]
  have hmm : min τ (4 * τ) ≤ max τ (4 * τ) := min_le_max
  have hmin : |min τ (4 * τ)| ≤ 4 * |τ| :=
    abs_le.mpr ⟨by linarith, hmm.trans hupp⟩
  have hmax : |max τ (4 * τ)| ≤ 4 * |τ| :=
    abs_le.mpr ⟨by linarith, hupp⟩
  have ha := (frequency_endpoint_abs ht ht1 hmin).trans hN
  have hb := (frequency_endpoint_abs ht ht1 hmax).trans hN
  exact ⟨(abs_le.mp ha).1, (abs_le.mp hb).2⟩

theorem center_frequency_mem_window {α τ t c : ℝ}
    (hc1 : 1 ≤ c) (hc2 : c ≤ 2) :
    centerFrequency α τ t c ∈ Icc (frequencyLower α τ t) (frequencyUpper α τ t) := by
  have hc : 1 ≤ c^2 ∧ c^2 ≤ 4 := by constructor <;> nlinarith
  have ht4 : 0 ≤ t^4 := by positivity
  by_cases hτ : 0 ≤ τ
  · have hle : τ ≤ 4 * τ := by linarith
    have hprod : 0 ≤ τ * t^4 := mul_nonneg hτ ht4
    have hlo := mul_le_mul_of_nonneg_left hc.1 hprod
    have hhi := mul_le_mul_of_nonneg_left hc.2 hprod
    simp only [centerFrequency, frequencyLower, frequencyUpper,
      min_eq_left hle, max_eq_right hle, mem_Icc]
    constructor <;> nlinarith only [hlo, hhi]
  · have hle : 4 * τ ≤ τ := by linarith
    have hprod : τ * t^4 ≤ 0 := mul_nonpos_of_nonpos_of_nonneg (le_of_not_ge hτ) ht4
    have hlo := mul_le_mul_of_nonpos_left hc.1 hprod
    have hhi := mul_le_mul_of_nonpos_left hc.2 hprod
    simp only [centerFrequency, frequencyLower, frequencyUpper,
      min_eq_right hle, max_eq_left hle, mem_Icc]
    constructor <;> nlinarith only [hlo, hhi]

theorem frequencyBudget_pos (N : ℕ) {τ : ℝ} (hτ : τ ≠ 0) :
    0 < frequencyBudget N τ := by
  unfold frequencyBudget
  exact div_pos (mul_pos (mul_pos (by norm_num) Real.pi_pos) (by positivity))
    (mul_pos (by norm_num) (abs_pos.mpr hτ))

theorem frequency_divisor_constant (N : ℕ) (α : ℝ) {τ t : ℝ}
    (hτ : τ ≠ 0) (ht : 0 < t) :
    Real.pi / intervalReserve N (frequencyLower α τ t) (frequencyUpper α τ t) =
      frequencyBudget N τ / t^4 := by
  have hτa : |τ| ≠ 0 := ne_of_gt (abs_pos.mpr hτ)
  have htn : t ≠ 0 := ne_of_gt ht
  have hN : 2 * (N : ℝ) + 3 ≠ 0 := ne_of_gt (by positivity)
  unfold intervalReserve
  rw [frequency_window_length]
  unfold frequencyBudget
  field_simp [hτa, htn, hN]
  <;> ring

theorem exists_perfect_annular_frequencies {α τ t : ℝ} (N : ℕ)
    (hτ : τ ≠ 0) (ht : 0 < t) (ht1 : t ≤ 1)
    (hN : |α| + 4 * |τ| ≤ (N : ℝ)) :
    ∃ Ω : Set ℝ, IsCompact Ω ∧ Perfect Ω ∧ IsTotallyDisconnected Ω ∧
      Ω ⊆ Icc (frequencyLower α τ t) (frequencyUpper α τ t) ∧
      0 < volume Ω ∧ ENNReal.ofReal ((3 * |τ| * t^4) / 2) ≤ volume Ω ∧
      ∀ ω ∈ Ω, RotationEstimate ω (frequencyBudget N τ / t^4) := by
  have hab := frequency_window_ordered (α := α) hτ ht
  have hends := frequency_window_integer_bounds ht.le ht1 hN
  let S := retained N (intervalReserve N (frequencyLower α τ t) (frequencyUpper α τ t))
    (frequencyLower α τ t) (frequencyUpper α τ t)
  have hSc : IsCompact S := retained_compact _ _ _ _
  have hvol : ENNReal.ofReal ((3 * |τ| * t^4) / 2) ≤ volume S := by
    simpa only [frequency_window_length] using retained_interval_volume N hab
  have hrot : ∀ ω ∈ S, RotationEstimate ω (frequencyBudget N τ / t^4) := by
    intro ω hω
    have hh := retained_interval_rotation N hab hends.1 hends.2 hω
    rwa [frequency_divisor_constant N α hτ ht] at hh
  obtain ⟨Ω, hsub, hc, hp, hv⟩ := exists_perfect_subset_same_volume hSc
  have hΩrot : ∀ ω ∈ Ω, RotationEstimate ω (frequencyBudget N τ / t^4) :=
    fun ω hω => hrot ω (hsub hω)
  have hΩvol : ENNReal.ofReal ((3 * |τ| * t^4) / 2) ≤ volume Ω := by
    rw [hv]
    exact hvol
  refine ⟨Ω, hc, hp, rotation_family_totally_disconnected hΩrot, ?_, ?_, hΩvol, hΩrot⟩
  · intro ω hω
    exact (hsub hω).1
  · exact (ENNReal.ofReal_pos.mpr
      (div_pos (mul_pos (mul_pos (by norm_num) (abs_pos.mpr hτ)) (pow_pos ht 4))
        (by norm_num))).trans_le hΩvol

theorem exists_uniform_annular_frequency_budget (α : ℝ) {τ : ℝ} (hτ : τ ≠ 0) :
    ∃ A : ℝ, 0 < A ∧ ∀ t : ℝ, 0 < t → t ≤ 1 →
      ∃ Ω : Set ℝ, IsCompact Ω ∧ Perfect Ω ∧ IsTotallyDisconnected Ω ∧
        Ω ⊆ Icc (frequencyLower α τ t) (frequencyUpper α τ t) ∧
        0 < volume Ω ∧ ENNReal.ofReal ((3 * |τ| * t^4) / 2) ≤ volume Ω ∧
        ∀ ω ∈ Ω, RotationEstimate ω (A / t^4) := by
  obtain ⟨N, hN⟩ := exists_nat_gt (|α| + 4 * |τ|)
  refine ⟨frequencyBudget N τ, frequencyBudget_pos N hτ, ?_⟩
  intro t ht ht1
  exact exists_perfect_annular_frequencies N hτ ht ht1 hN.le

end ABCFlow.Annular

