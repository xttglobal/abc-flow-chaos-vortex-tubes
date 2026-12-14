/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMReturnEventJet3
import ABCFlow.KAMFluxPrimitiveJetBasis
import ABCFlow.FlowThirdDerivative

/-! Exact physical meaning of the core-II fixed-time source jets.

Only spatial coordinates are scaled. The physical base point, time, and
ordered ambient section directions are unchanged; the factors are 1, π, π².
These identities supply no interval enclosure or variable-event return jet.
-/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.KAM.SourcePhysicalJets
open scoped ContDiff

private theorem section_axis (j : Fin 2) :
    sectionLinear .ii (fluxAxis j) = ![e₁ .ii,e₂ .ii] j := by
  fin_cases j <;> ext i <;> fin_cases i <;>
    simp [sectionLinear, Foundations.Dynamics.chartLinear, fluxAxis,
      Pi.single_apply, Fin.ext_iff, e₁, e₂]

private theorem iterated_coordinate (n : ℕ) (f : Space → Space)
    (hf : ContDiff ℝ n f) (x : Space) (d : Fin n → Space) (i : Fin 3) :
    (iteratedFDeriv ℝ n f x d) i =
      iteratedFDeriv ℝ n (fun y => f y i) x d := by
  have he := (ContinuousLinearMap.proj i : Space →L[ℝ] ℝ).iteratedFDeriv_comp_left
    hf.contDiffAt (x := x) (i := n) le_rfl
  simpa only [Function.comp_apply, ContinuousLinearMap.proj_apply] using!
    (congrArg (fun M => M d) he).symm

theorem source1_eq (T : ℝ) (m : Plane) (j : Fin 2) :
    ReturnEventJet.source1 .ii T m (fluxAxis j) =
      flowDerivative T (Real.pi • chart .ii m) (![e₁ .ii,e₂ .ii] j) := by
  have h := fixedTimeSource_iterated .ii T 1 m ![fluxAxis j]
  simp only [iteratedFDeriv_one_apply, Matrix.cons_val_zero] at h
  change fderiv ℝ (fixedTimeSource .ii T) m (fluxAxis j) = _
  rw [h, section_axis, (scaledFlow_hasFDerivAt_spatial T (chart .ii m)).fderiv]
  rfl

theorem source2_eq (T : ℝ) (m : Plane) (a b : Fin 2) :
    ReturnEventJet.source2 .ii T m (fluxAxis a) (fluxAxis b) =
      Real.pi • flowHessian T (Real.pi • chart .ii m)
        (![e₁ .ii,e₂ .ii] a) (![e₁ .ii,e₂ .ii] b) := by
  have hd : (fun j : Fin 2 => sectionLinear .ii (![fluxAxis a,fluxAxis b] j)) =
      ![![e₁ .ii,e₂ .ii] a,![e₁ .ii,e₂ .ii] b] := by
    funext j
    fin_cases j <;> exact section_axis _
  rw [ReturnEventJet.source2, fixedTimeSource_iterated, hd]
  ext i
  rw [iterated_coordinate 2 (scaledFlow T) (scaledFlow_contDiff_spatial T 2)]
  change iteratedFDeriv ℝ 2 (fun y => scaledFlow T y i) (chart .ii m)
    ![![e₁ .ii,e₂ .ii] a,![e₁ .ii,e₂ .ii] b] =
      Real.pi * flowHessian T (Real.pi • chart .ii m)
        (![e₁ .ii,e₂ .ii] a) (![e₁ .ii,e₂ .ii] b) i
  exact scaledFlow_second_coordinate_eq_flowHessian T (chart .ii m) _ _ i

theorem source3_eq (T : ℝ) (m : Plane) (w u v : Fin 2) :
    ReturnEventJet.source3 .ii T m (fluxAxis w) (fluxAxis u) (fluxAxis v) =
      Real.pi^2 • flowThirdDerivative T (Real.pi • chart .ii m)
        (![e₁ .ii,e₂ .ii] w) (![e₁ .ii,e₂ .ii] u) (![e₁ .ii,e₂ .ii] v) := by
  have hd : (fun j : Fin 3 =>
      sectionLinear .ii (![fluxAxis w,fluxAxis u,fluxAxis v] j)) =
      ![![e₁ .ii,e₂ .ii] w,![e₁ .ii,e₂ .ii] u,![e₁ .ii,e₂ .ii] v] := by
    funext j
    fin_cases j <;> exact section_axis _
  rw [ReturnEventJet.source3, fixedTimeSource_iterated, hd]
  ext i
  rw [iterated_coordinate 3 (scaledFlow T) (scaledFlow_contDiff_spatial T 3)]
  change iteratedFDeriv ℝ 3 (fun y => scaledFlow T y i) (chart .ii m)
    ![![e₁ .ii,e₂ .ii] w,![e₁ .ii,e₂ .ii] u,![e₁ .ii,e₂ .ii] v] =
      Real.pi^2 * flowThirdDerivative T (Real.pi • chart .ii m)
        (![e₁ .ii,e₂ .ii] w) (![e₁ .ii,e₂ .ii] u) (![e₁ .ii,e₂ .ii] v) i
  rw [scaledFlow_third_coordinate, flowThirdDerivative_coordinate]

end ABCFlow.KAM.SourcePhysicalJets

