/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.MeasureTheory.Measure.Hausdorff

/-! A Lipschitz map on a real subset increases one-dimensional Lebesgue
outer measure by at most its Lipschitz constant. Subtype measure is linked
explicitly by the isometric inclusion, without extending the function. -/
set_option autoImplicit false
noncomputable section
open MeasureTheory
open scoped ENNReal NNReal

namespace ABCFlow.ScalarLabelMeasure

theorem volume_range_le {A : Set ℝ} {f : A → ℝ} {L : ℝ≥0}
    (hf : LipschitzWith L f) : volume (Set.range f) ≤ (L : ℝ≥0∞) * volume A := by
  have hi := (isometry_subtype_coe (s := A)).hausdorffMeasure_image
    (d := 1) (Or.inl (by norm_num)) (Set.univ : Set A)
  have he : ((↑) : A → ℝ) '' (Set.univ : Set A) = A := by
    ext x
    constructor
    · rintro ⟨a, _, rfl⟩
      exact a.property
    · intro hx
      exact ⟨⟨x, hx⟩, Set.mem_univ _, rfl⟩
  rw [he, hausdorffMeasure_real] at hi
  have hh := hf.hausdorffMeasure_image_le (d := 1) (by norm_num) (Set.univ : Set A)
  rw [Set.image_univ, hausdorffMeasure_real, ENNReal.rpow_one, ← hi] at hh
  exact hh

theorem positive_volume_of_positive_range {A : Set ℝ} {f : A → ℝ} {L : ℝ≥0}
    (hf : LipschitzWith L f) (hpos : 0 < volume (Set.range f)) : 0 < volume A := by
  by_contra hn
  have hz : volume A = 0 := le_antisymm (le_of_not_gt hn) bot_le
  have hh := volume_range_le hf
  rw [hz, mul_zero] at hh
  exact (not_le_of_gt hpos) hh

end ABCFlow.ScalarLabelMeasure

