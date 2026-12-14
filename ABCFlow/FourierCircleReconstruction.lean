/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.FourierInputDecay
import ABCFlow.FourierInputSeries
import Mathlib.Analysis.Fourier.AddCircle

/-! Identify actual integral coefficients with normalized circle Fourier
coefficients and reconstruct the original function on a real interval. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Cohomological

local instance : Fact (0<2*Real.pi) := ⟨Real.two_pi_pos⟩

theorem circle_fourier_eq_mode (k : ℤ) (x : ℝ) :
    fourier k (x : AddCircle (2*Real.pi))=mode k (x : ℂ) := by
  rw [fourier_coe_apply,mode]
  congr 1
  push_cast
  have hpi : (Real.pi : ℂ)≠0 := Complex.ofReal_ne_zero.mpr Real.pi_ne_zero
  field_simp
  <;> ring

def inputCircleLift (f : ℂ → ℂ) : AddCircle (2*Real.pi) → ℂ :=
  AddCircle.liftIoc (2*Real.pi) 0 (fun x : ℝ => f (x : ℂ))

theorem circle_coeff_eq_input (f : ℂ → ℂ) (k : ℤ) :
    fourierCoeff (inputCircleLift f) k=fourierInputCoeff f k := by
  rw [inputCircleLift,fourierCoeff_eq_intervalIntegral _ _ 0,fourierInputCoeff]
  simp only [zero_add]
  congr 1
  apply intervalIntegral.integral_congr_ae
  exact MeasureTheory.ae_of_all _ (fun x hx => by
    have hx' : x∈Set.Ioc 0 (2*Real.pi) := by
      simpa only [Set.uIoc_of_le Real.two_pi_pos.le] using hx
    rw [AddCircle.liftIoc_zero_coe_apply hx',circle_fourier_eq_mode,smul_eq_mul,mul_comm])

theorem inputCircleLift_continuous {f : ℂ → ℂ} {r : ℝ} (hr : 0<r)
    (hf : DifferentiableOn ℂ f (strip r))
    (hp : ∀ z∈strip r, f (z+((2*Real.pi : ℝ) : ℂ))=f z) :
    Continuous (inputCircleLift f) := by
  apply AddCircle.liftIoc_zero_continuous
  · simpa using (hp 0 (by simpa [strip] using hr)).symm
  · exact hf.continuousOn.comp Complex.continuous_ofReal.continuousOn
      (fun x _ => by simpa [strip] using hr)

theorem input_series_eq_real {f : ℂ → ℂ} {r K : ℝ} (hr : 0<r)
    (hf : DifferentiableOn ℂ f (strip r))
    (hp : ∀ z∈strip r, f (z+((2*Real.pi : ℝ) : ℂ))=f z)
    (hbound : ∀ z∈strip r, ‖f z‖≤K)
    {x : ℝ} (hx : x∈Set.Ioc 0 (2*Real.pi)) :
    series (fourierInputCoeff f) (x : ℂ)=f (x : ℂ) := by
  let F : C(AddCircle (2*Real.pi),ℂ) :=
    ⟨inputCircleLift f,inputCircleLift_continuous hr hf hp⟩
  have hc (k : ℤ) : fourierCoeff F k=fourierInputCoeff f k :=
    circle_coeff_eq_input f k
  have hs : Summable (fourierCoeff F) :=
    (coefficients_summable hr (fourierInputCoeff_decay hr hf hp hbound)).congr
      (fun k => (hc k).symm)
  have hh := has_pointwise_sum_fourier_series_of_summable hs
    (x : AddCircle (2*Real.pi))
  have he : F (x : AddCircle (2*Real.pi))=f (x : ℂ) :=
    AddCircle.liftIoc_zero_coe_apply (f := fun t : ℝ => f (t : ℂ)) hx
  simpa only [series,hc,circle_fourier_eq_mode,smul_eq_mul,he] using hh.tsum_eq

end ABCFlow.Cohomological

