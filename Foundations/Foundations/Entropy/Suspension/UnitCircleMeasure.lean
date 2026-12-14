/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Suspension.UnitSlabCoordinates

/-! The exact half-open real phase law of the normalized unit circle. -/
noncomputable section
open MeasureTheory Set
open scoped ENNReal
namespace Foundations.Entropy.UnitSlab

theorem circleProbability_one : RotationSkewProduct.circleProbability 1 = (volume : Measure Circle) := by
  simp [RotationSkewProduct.circleProbability]

/-- The phase uses `[0,1)`; replacing `(0,1]` is justified at the measure level. -/
theorem unitPhase_preserving : MeasurePreserving (CircleGrid.phase 1)
    (RotationSkewProduct.circleProbability 1) (volume.restrict (Ico (0 : ℝ) 1)) := by
  rw [circleProbability_one]
  let e := AddCircle.measurableEquivIco (1 : ℝ) 0
  have hc : MeasurePreserving (Subtype.val : Ico (0 : ℝ) (0+1) → ℝ)
      (volume.comap Subtype.val) (volume.restrict (Ico (0 : ℝ) (0+1))) :=
    measurePreserving_subtype_coe measurableSet_Ico
  have hq : MeasurePreserving ((↑) : ℝ → Circle)
      (volume.restrict (Ico (0 : ℝ) (0+1))) volume := by
    rw [restrict_Ico_eq_restrict_Ioc]
    exact AddCircle.measurePreserving_mk 1 0
  have he : MeasurePreserving e.symm (volume.comap Subtype.val) volume := hq.comp hc
  have hf := hc.comp (MeasurePreserving.symm e.symm he)
  convert hf using 1 <;> first | rfl | simp

/-- Integration in the original circle law equals literal Lebesgue integration in phase. -/
theorem lintegral_unitPhase (f : ℝ → ℝ≥0∞) (hf : Measurable f) :
    (∫⁻ u : Circle, f (CircleGrid.phase 1 u) ∂(RotationSkewProduct.circleProbability 1)) =
      ∫⁻ s in Ico (0 : ℝ) 1, f s :=
  unitPhase_preserving.lintegral_comp hf

end Foundations.Entropy.UnitSlab
