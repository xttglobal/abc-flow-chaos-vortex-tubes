/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.UnitTorusUniqueMeasure
import ABCFlow.RotationRoofEquidistribution

/-! Invariance and uniqueness of the literal physical equidistribution
measure, through the same original roof conjugacy. -/
set_option autoImplicit false
noncomputable section
open Set MeasureTheory
namespace ABCFlow

theorem measurePreserving_pushforward {X Y : Type*} [MeasurableSpace X] [MeasurableSpace Y]
    (H : X → Y) (hH : Measurable H) (f : X → X) (g : Y → Y) (hg : Measurable g)
    (hc : ∀ x, g (H x)=H (f x)) (μ : Measure X) (hf : MeasurePreserving f μ μ) :
    MeasurePreserving g (Measure.map H μ) (Measure.map H μ) := by
  refine ⟨hg,?_⟩
  calc
    Measure.map g (Measure.map H μ)=Measure.map (g ∘ H) μ := Measure.map_map hg hH
    _=Measure.map (H ∘ f) μ := congrArg (fun u => Measure.map u μ) (funext hc)
    _=Measure.map H (Measure.map f μ) := (Measure.map_map hH hf.measurable).symm
    _=Measure.map H μ := by rw [hf.map_eq]

namespace RotationRoofData
variable {D : CompactReturnData Circle} {ω : ℝ} (Q : RotationRoofData D ω)

theorem phaseHomeomorph_symm_flow (x : D.flowTube) (t : ℝ) :
    Q.phaseHomeomorph.symm (D.tubeFlow t x)=
      UnitTorusDynamics.linearPath (UnitTorusDynamics.velocity (ω/(2*Real.pi)) Q.mean)
        (Q.phaseHomeomorph.symm x) t := by
  apply Q.phaseHomeomorph.injective
  rw [Homeomorph.apply_symm_apply,Q.phaseHomeomorph_flow,Homeomorph.apply_symm_apply]

theorem equidistributionMeasure_preserving (t : ℝ) :
    MeasurePreserving (D.tubeFlow t) Q.equidistributionMeasure Q.equidistributionMeasure := by
  exact measurePreserving_pushforward Q.phaseHomeomorph Q.phaseHomeomorph.continuous.measurable
    (fun x => UnitTorusDynamics.linearPath
      (UnitTorusDynamics.velocity (ω/(2*Real.pi)) Q.mean) x t)
    (D.tubeFlow t) (D.tubeFlow.continuous continuous_const continuous_id).measurable
    (fun x => (Q.phaseHomeomorph_flow x t).symm) UnitTorusDynamics.probability
    (UnitTorusDynamics.probability_preserving _ t)

theorem unique_invariant_probability (hω : Irrational (ω/(2*Real.pi)))
    (ν : Measure D.flowTube) [IsProbabilityMeasure ν]
    (hInv : ∀ t : ℝ, MeasurePreserving (D.tubeFlow t) ν ν) :
    ν=Q.equidistributionMeasure := by
  let μ := Measure.map Q.phaseHomeomorph.symm ν
  letI : IsProbabilityMeasure μ :=
    Measure.isProbabilityMeasure_map Q.phaseHomeomorph.symm.continuous.measurable.aemeasurable
  have hμ : ∀ t : ℝ, MeasurePreserving
      (fun x => UnitTorusDynamics.linearPath
        (UnitTorusDynamics.velocity (ω/(2*Real.pi)) Q.mean) x t) μ μ := by
    intro t
    exact measurePreserving_pushforward Q.phaseHomeomorph.symm
      Q.phaseHomeomorph.symm.continuous.measurable (D.tubeFlow t) _
      (Homeomorph.addRight (fun j =>
        ((t*UnitTorusDynamics.velocity (ω/(2*Real.pi)) Q.mean j:ℝ):UnitAddCircle))).continuous.measurable
      (fun x => (Q.phaseHomeomorph_symm_flow x t).symm) ν (hInv t)
  have he := UnitTorusDynamics.unique_invariant_probability hω Q.mean_pos.ne' μ hμ
  apply Q.phaseHomeomorph.symm.measurableEmbedding.map_injective
  change μ=Measure.map Q.phaseHomeomorph.symm (Measure.map Q.phaseHomeomorph
    UnitTorusDynamics.probability)
  rw [he,Measure.map_map Q.phaseHomeomorph.symm.continuous.measurable
    Q.phaseHomeomorph.continuous.measurable]
  simp only [Function.comp_def,Homeomorph.symm_apply_apply,Measure.map_id']

end RotationRoofData
end ABCFlow

