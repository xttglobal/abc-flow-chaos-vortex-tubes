/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.UnitTorusInvariantMeasure
import ABCFlow.ContinuousOrbitAverage
import Mathlib.MeasureTheory.Measure.HasOuterApproxClosed

/-! Unique invariant probability for the full irrational real linear flow,
identified by its continuous integral functional on the dense Fourier span. -/
set_option autoImplicit false
noncomputable section
open Set MeasureTheory
namespace ABCFlow.UnitTorusDynamics

theorem invariant_mean_eq {α h : ℝ} (hα : Irrational α) (hh : h ≠ 0)
    (ν : Measure PhaseSpace) [IsProbabilityMeasure ν]
    (hInv : ∀ t : ℝ, MeasurePreserving (fun x => linearPath (velocity α h) x t) ν ν) :
    probabilityMeanCLM ν=probabilityMeanCLM probability := by
  apply ContinuousLinearMap.ext_on
    (Submodule.dense_iff_topologicalClosure_eq_top.mpr
      UnitAddTorus.span_mFourier_closure_eq_top)
  rintro _ ⟨n,rfl⟩
  simp only [probabilityMeanCLM_apply,invariant_integral_character hα hh ν hInv,
    integral_character]

theorem unique_invariant_probability {α h : ℝ} (hα : Irrational α) (hh : h ≠ 0)
    (ν : Measure PhaseSpace) [IsProbabilityMeasure ν]
    (hInv : ∀ t : ℝ, MeasurePreserving (fun x => linearPath (velocity α h) x t) ν ν) :
    ν=probability := by
  apply ext_of_forall_integral_eq_of_IsFiniteMeasure
  intro f
  let g : C(PhaseSpace,ℂ) := ⟨fun x => (f x:ℂ),Complex.continuous_ofReal.comp f.continuous⟩
  have he := congrArg (fun L : C(PhaseSpace,ℂ) →L[ℂ] ℂ => L g)
    (invariant_mean_eq hα hh ν hInv)
  simp only [probabilityMeanCLM_apply] at he
  have hr := congrArg Complex.re he
  simpa [g,integral_complex_ofReal] using hr

end ABCFlow.UnitTorusDynamics

