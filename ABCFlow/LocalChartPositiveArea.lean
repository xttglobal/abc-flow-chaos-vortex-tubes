/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.MeasureTheory.Function.Jacobian
import Mathlib.MeasureTheory.Measure.Haar.Disintegration
import Mathlib.Analysis.Calculus.FDeriv.Add

/-! Qualitative positive area under actual local changes of coordinates.
Differentiable inverse control suffices; exact area preservation is not used. -/
set_option autoImplicit false
noncomputable section
open Set MeasureTheory

namespace ABCFlow.LocalChart

section SameSpace
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]

theorem positive_image_of_differentiable_leftInverse
    (μ : Measure E) [Measure.IsAddHaarMeasure μ] {H I : E → E} {U : Set E}
    (hpos : 0 < μ U) (hI : DifferentiableOn ℝ I (H '' U))
    (hinv : ∀ x ∈ U, I (H x)=x) : 0 < μ (H '' U) := by
  by_contra hn
  have hnull : μ (H '' U)=0 := le_antisymm (not_lt.mp hn) zero_le
  have hnull' : μ (I '' (H '' U))=0 :=
    addHaar_image_eq_zero_of_differentiableOn_of_addHaar_eq_zero μ hI hnull
  have hsub : U ⊆ I '' (H '' U) := by
    intro x hx
    exact ⟨H x,⟨x,hx,rfl⟩,hinv x hx⟩
  exact (not_le_of_gt hpos) ((measure_mono hsub).trans_eq hnull')

theorem positive_image_translation (μ : Measure E) [Measure.IsAddHaarMeasure μ]
    (a : E) {U : Set E} (hpos : 0 < μ U) : 0 < μ ((fun x => a+x) '' U) := by
  apply positive_image_of_differentiable_leftInverse μ (I := fun y => y-a) hpos
  · exact (differentiable_id.sub (differentiable_const a)).differentiableOn
  · intro x hx
    exact add_sub_cancel_left a x

end SameSpace

section CrossSpace
variable {E F : Type*}
  [NormedAddCommGroup E] [NormedSpace ℝ E]
  [MeasurableSpace E] [BorelSpace E] [LocallyCompactSpace E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]
  [MeasurableSpace F] [BorelSpace F]

theorem positive_image_continuousLinearEquiv
    (μ : Measure E) (ν : Measure F) [Measure.IsAddHaarMeasure μ] [Measure.IsAddHaarMeasure ν]
    (e : E ≃L[ℝ] F) {U : Set E} (hpos : 0 < μ U) : 0 < ν (e '' U) := by
  by_contra hn
  have hnull : ν (e '' U)=0 := le_antisymm (not_lt.mp hn) zero_le
  let L : E →ₗ[ℝ] F := e.toLinearMap
  obtain ⟨a,ha,hmap⟩ := L.exists_map_addHaar_eq_smul_addHaar μ ν e.surjective
  have hmeas : AEMeasurable (e : E → F) μ := e.continuous.measurable.aemeasurable
  have hle := Measure.le_map_apply_image hmeas U
  change μ U ≤ (Measure.map L μ) (e '' U) at hle
  rw [hmap,Measure.smul_apply,hnull,smul_zero] at hle
  exact (not_le_of_gt hpos) hle

end CrossSpace
end ABCFlow.LocalChart

