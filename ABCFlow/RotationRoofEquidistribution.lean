/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.UnitTorusEquidistribution
import ABCFlow.RotationRoofEquivariance

/-! Every-orbit physical-time averages through the SAME original roof
conjugacy, for its explicitly transported normalized Haar probability. -/
set_option autoImplicit false
noncomputable section
open Set Filter MeasureTheory
open scoped Topology
namespace ABCFlow

def unitAngleHomeomorph : UnitTorusDynamics.PhaseSpace ≃ₜ Circle × AddCircle (1:ℝ) :=
  (Homeomorph.finTwoArrow (X:=UnitAddCircle)).trans
    ((AddCircle.homeomorphCircle (T:=(1:ℝ)) one_ne_zero).prodCongr (Homeomorph.refl _))

theorem unitAngleHomeomorph_apply (x : UnitTorusDynamics.PhaseSpace) :
    unitAngleHomeomorph x=(AddCircle.toCircle (x 0),x 1) := by
  change (AddCircle.homeomorphCircle one_ne_zero (x 0),x 1)=_
  rw [AddCircle.homeomorphCircle_apply]

namespace RotationRoofData
variable {D : CompactReturnData Circle} {ω : ℝ} (Q : RotationRoofData D ω)

theorem unitAngle_linearPath (x : UnitTorusDynamics.PhaseSpace) (t : ℝ) :
    unitAngleHomeomorph
      (UnitTorusDynamics.linearPath (UnitTorusDynamics.velocity (ω/(2*Real.pi)) Q.mean) x t)=
      Q.linearFlow t (unitAngleHomeomorph x) := by
  rw [unitAngleHomeomorph_apply,Q.linearFlow_apply,unitAngleHomeomorph_apply]
  apply Prod.ext
  · change AddCircle.toCircle (x 0+((t*((ω/(2*Real.pi))/Q.mean):ℝ):UnitAddCircle))=
      AddCircle.toCircle (x 0)*Circle.exp (ω*(t/Q.mean))
    rw [AddCircle.toCircle_add,AddCircle.toCircle_apply_mk]
    congr 1
    apply congrArg Circle.exp
    field_simp
  · change x 1+((t*(1/Q.mean):ℝ):UnitAddCircle)=x 1+((t/Q.mean:ℝ):UnitAddCircle)
    rw [mul_one_div]

def phaseHomeomorph : UnitTorusDynamics.PhaseSpace ≃ₜ D.flowTube :=
  unitAngleHomeomorph.trans Q.tubeCoordinates.symm

theorem phaseHomeomorph_flow (x : UnitTorusDynamics.PhaseSpace) (t : ℝ) :
    Q.phaseHomeomorph
      (UnitTorusDynamics.linearPath (UnitTorusDynamics.velocity (ω/(2*Real.pi)) Q.mean) x t)=
      D.tubeFlow t (Q.phaseHomeomorph x) := by
  change Q.tubeCoordinates.symm (unitAngleHomeomorph _)=
    D.tubeFlow t (Q.tubeCoordinates.symm (unitAngleHomeomorph x))
  rw [Q.unitAngle_linearPath,Q.tube_inverse_equivariance]

def equidistributionMeasure : Measure D.flowTube :=
  Measure.map Q.phaseHomeomorph UnitTorusDynamics.probability

instance equidistributionMeasure_isProbability : IsProbabilityMeasure Q.equidistributionMeasure :=
  Measure.isProbabilityMeasure_map Q.phaseHomeomorph.continuous.measurable.aemeasurable

theorem equidistribution_complex (hω : Irrational (ω/(2*Real.pi)))
    (x : D.flowTube) (f : C(D.flowTube,ℂ)) :
    Tendsto (fun t : ℝ => t⁻¹ • ∫ s in (0:ℝ)..t, f (D.tubeFlow s x)) atTop
      (𝓝 (∫ y, f y ∂Q.equidistributionMeasure)) := by
  let g : C(UnitTorusDynamics.PhaseSpace,ℂ) :=
    ⟨fun y => f (Q.phaseHomeomorph y),f.continuous.comp Q.phaseHomeomorph.continuous⟩
  have he := UnitTorusDynamics.equidistribution hω Q.mean_pos.ne'
    (Q.phaseHomeomorph.symm x) g
  change Tendsto _ _ (𝓝 (∫ y, f y ∂Measure.map Q.phaseHomeomorph UnitTorusDynamics.probability))
  rw [integral_map Q.phaseHomeomorph.continuous.measurable.aemeasurable
    f.continuous.aestronglyMeasurable]
  simpa only [g,ContinuousMap.coe_mk,
    Q.phaseHomeomorph_flow,Homeomorph.apply_symm_apply] using he

theorem equidistribution_real (hω : Irrational (ω/(2*Real.pi)))
    (x : D.flowTube) (f : C(D.flowTube,ℝ)) :
    Tendsto (fun t : ℝ => t⁻¹ * ∫ s in (0:ℝ)..t, f (D.tubeFlow s x)) atTop
      (𝓝 (∫ y, f y ∂Q.equidistributionMeasure)) := by
  let g : C(D.flowTube,ℂ) := ⟨fun y => (f y:ℂ),Complex.continuous_ofReal.comp f.continuous⟩
  have he := Q.equidistribution_complex hω x g
  have hr := Complex.continuous_re.continuousAt.tendsto.comp he
  simpa [g,Function.comp_def,intervalIntegral.integral_ofReal,integral_complex_ofReal,
    smul_eq_mul] using hr

end RotationRoofData
end ABCFlow

