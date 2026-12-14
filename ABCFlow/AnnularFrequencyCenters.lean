/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.AnnularFrequencyWindow
import Mathlib.Topology.Order.IntermediateValue

/-! Exact radial centers for the full annular frequency window.
Existence uses the intermediate value theorem; nonzero twist gives uniqueness. -/
set_option autoImplicit false
noncomputable section
open Set

namespace ABCFlow.Annular

theorem centerFrequency_continuous (α τ t : ℝ) :
    Continuous (centerFrequency α τ t) := by
  unfold centerFrequency
  exact continuous_const.add (continuous_const.mul (continuous_id.pow 2))

theorem exists_frequency_center {α τ t ω : ℝ}
    (hω : ω ∈ Icc (frequencyLower α τ t) (frequencyUpper α τ t)) :
    ∃ c : ℝ, 1 ≤ c ∧ c ≤ 2 ∧ centerFrequency α τ t c = ω := by
  have hf := centerFrequency_continuous α τ t
  have h1 : centerFrequency α τ t 1 = α + τ * t^4 := by
    simp only [centerFrequency, one_pow, mul_one]
  have h2 : centerFrequency α τ t 2 = α + 4 * τ * t^4 := by
    unfold centerFrequency
    ring
  by_cases hτ : 0 ≤ τ
  · have hle : τ ≤ 4 * τ := by linarith
    have hω' : ω ∈ Icc (centerFrequency α τ t 1) (centerFrequency α τ t 2) := by
      rw [h1, h2]
      simpa only [frequencyLower, frequencyUpper, min_eq_left hle, max_eq_right hle] using hω
    obtain ⟨c, hc, he⟩ :=
      intermediate_value_Icc (by norm_num : (1 : ℝ) ≤ 2) hf.continuousOn hω'
    exact ⟨c, hc.1, hc.2, he⟩
  · have hle : 4 * τ ≤ τ := by linarith
    have hω' : ω ∈ Icc (centerFrequency α τ t 2) (centerFrequency α τ t 1) := by
      rw [h2, h1]
      simpa only [frequencyLower, frequencyUpper, min_eq_right hle, max_eq_left hle] using hω
    obtain ⟨c, hc, he⟩ :=
      intermediate_value_Icc' (by norm_num : (1 : ℝ) ≤ 2) hf.continuousOn hω'
    exact ⟨c, hc.1, hc.2, he⟩

theorem centerFrequency_injOn {α τ t : ℝ} (hτ : τ ≠ 0) (ht : 0 < t) :
    InjOn (centerFrequency α τ t) (Icc 1 2) := by
  intro c hc d hd he
  have hcoef : τ * t^4 ≠ 0 := mul_ne_zero hτ (pow_ne_zero 4 (ne_of_gt ht))
  have hmul : (τ * t^4) * c^2 = (τ * t^4) * d^2 := by
    exact add_left_cancel (show α + (τ * t^4) * c^2 = α + (τ * t^4) * d^2 from he)
  have hs : c^2 = d^2 := mul_left_cancel₀ hcoef hmul
  have hzero : (c - d) * (c + d) = 0 := by nlinarith only [hs]
  rcases mul_eq_zero.mp hzero with hdiff | hsum
  · exact sub_eq_zero.mp hdiff
  · exfalso
    linarith [hc.1, hd.1]

theorem exists_unique_frequency_center {α τ t ω : ℝ}
    (hτ : τ ≠ 0) (ht : 0 < t)
    (hω : ω ∈ Icc (frequencyLower α τ t) (frequencyUpper α τ t)) :
    ∃! c : ℝ, c ∈ Icc 1 2 ∧ centerFrequency α τ t c = ω := by
  obtain ⟨c, hc1, hc2, he⟩ := exists_frequency_center hω
  refine ⟨c, ⟨⟨hc1, hc2⟩, he⟩, ?_⟩
  intro d hd
  exact centerFrequency_injOn hτ ht hd.1 ⟨hc1, hc2⟩ (hd.2.trans he.symm)

theorem centerFrequency_image_interval (α τ t : ℝ) :
    centerFrequency α τ t '' Icc 1 2 =
      Icc (frequencyLower α τ t) (frequencyUpper α τ t) := by
  apply Set.Subset.antisymm
  · rintro ω ⟨c, hc, rfl⟩
    exact center_frequency_mem_window hc.1 hc.2
  · intro ω hω
    obtain ⟨c, hc1, hc2, he⟩ := exists_frequency_center hω
    exact ⟨c, ⟨hc1, hc2⟩, he⟩

end ABCFlow.Annular

