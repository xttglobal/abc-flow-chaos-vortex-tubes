/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.NormalFormInvariantDensity
import Mathlib.MeasureTheory.Function.Jacobian

/-! Restricted weighted area preservation from actual local Jacobian balance.
Injectivity and positivity at both source and image are explicit. There is
no claim that the source set is invariant or the map globally measurable. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.NormalForm
open Set MeasureTheory Filter
open scoped ENNReal

def weightedArea (ρ : ℂ → ℝ) : Measure ℂ :=
  volume.withDensity (fun w => ENNReal.ofReal (ρ w))

theorem density_absolute_jacobian {K : ℂ → ℂ} {ρ : ℂ → ℝ} {w : ℂ}
    (hp : 0<ρ w) (hpk : 0<ρ (K w))
    (hb : ρ (K w)*(fderiv ℝ K w).toLinearMap.det=ρ w) :
    ENNReal.ofReal |(fderiv ℝ K w).toLinearMap.det| * ENNReal.ofReal (ρ (K w))=
      ENNReal.ofReal (ρ w) := by
  have hd : 0<(fderiv ℝ K w).toLinearMap.det := by
    apply (mul_pos_iff_of_pos_left hpk).mp
    rwa [hb]
  rw [abs_of_pos hd,← ENNReal.ofReal_mul hd.le,mul_comm,hb]

theorem weighted_image_mass {K : ℂ → ℂ} {ρ : ℂ → ℝ} {S : Set ℂ}
    (hS : MeasurableSet S) (hK : ∀ w ∈ S, DifferentiableAt ℝ K w) (hinj : InjOn K S)
    (hp : ∀ w ∈ S, 0<ρ w) (hpk : ∀ w ∈ S, 0<ρ (K w))
    (hb : ∀ w ∈ S, ρ (K w)*(fderiv ℝ K w).toLinearMap.det=ρ w) :
    weightedArea ρ (K '' S)=weightedArea ρ S := by
  have hd (w : ℂ) (hw : w ∈ S) : HasFDerivWithinAt K (fderiv ℝ K w) S w :=
    (hK w hw).hasFDerivAt.hasFDerivWithinAt
  have hIm := measurable_image_of_fderivWithin hS hd hinj
  rw [weightedArea,withDensity_apply _ hIm,withDensity_apply _ hS,
    lintegral_image_eq_lintegral_abs_det_fderiv_mul volume hS hd hinj]
  apply setLIntegral_congr_fun hS
  intro w hw
  exact density_absolute_jacobian (hp w hw) (hpk w hw) (hb w hw)

theorem weighted_restricted_pushforward {K : ℂ → ℂ} {ρ : ℂ → ℝ} {S : Set ℂ}
    (hS : MeasurableSet S) (hK : ∀ w ∈ S, DifferentiableAt ℝ K w) (hinj : InjOn K S)
    (hp : ∀ w ∈ S, 0<ρ w) (hpk : ∀ w ∈ S, 0<ρ (K w))
    (hb : ∀ w ∈ S, ρ (K w)*(fderiv ℝ K w).toLinearMap.det=ρ w) :
    Measure.map K ((weightedArea ρ).restrict S)=(weightedArea ρ).restrict (K '' S) := by
  classical
  have hd (w : ℂ) (hw : w ∈ S) : HasFDerivWithinAt K (fderiv ℝ K w) S w :=
    (hK w hw).hasFDerivAt.hasFDerivWithinAt
  have hIm := measurable_image_of_fderivWithin hS hd hinj
  have hKm : AEMeasurable K (volume.restrict S) :=
    (show ContinuousOn K S from fun w hw => (hK w hw).continuousAt.continuousWithinAt).aemeasurable hS
  have hKmρ : AEMeasurable K ((volume.restrict S).withDensity (fun w => ENNReal.ofReal (ρ w))) :=
    hKm.mono_ac (withDensity_absolutelyContinuous _ _)
  apply Measure.ext
  intro B hB
  have hpre : NullMeasurableSet (K ⁻¹' B) (volume.restrict S) := hKm.nullMeasurableSet_preimage hB
  have hi : (∫⁻ y in K '' S, B.indicator (fun y => ENNReal.ofReal (ρ y)) y) =
      ∫⁻ w in S, (K ⁻¹' B).indicator (fun w => ENNReal.ofReal (ρ w)) w := by
    rw [lintegral_image_eq_lintegral_abs_det_fderiv_mul volume hS hd hinj]
    apply setLIntegral_congr_fun hS
    intro w hw
    by_cases hbw : K w ∈ B
    · simp only [indicator_of_mem hbw,indicator_of_mem (show w ∈ K ⁻¹' B from hbw)]
      exact density_absolute_jacobian (hp w hw) (hpk w hw) (hb w hw)
    · simp only [indicator_of_notMem hbw,indicator_of_notMem (show w ∉ K ⁻¹' B from hbw),mul_zero]
  rw [lintegral_indicator hB,Measure.restrict_restrict hB,lintegral_indicator₀ hpre] at hi
  change Measure.map K ((volume.withDensity (fun w => ENNReal.ofReal (ρ w))).restrict S) B =
    (volume.withDensity (fun w => ENNReal.ofReal (ρ w))).restrict (K '' S) B
  rw [restrict_withDensity hS,Measure.map_apply_of_aemeasurable hKmρ hB,
    withDensity_apply₀ _ hpre,Measure.restrict_apply hB,withDensity_apply _ (hB.inter hIm)]
  exact hi.symm

end ABCFlow.NormalForm

