/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.FourierActualSolver
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic

/-! The explicit quotient solution has zero actual integral mean.
The exchange of the infinite sum and interval integral is proved. -/
set_option autoImplicit false
noncomputable section
open MeasureTheory

namespace ABCFlow.Cohomological

theorem mode_integral_zero {k : ℤ} (hk : k≠0) :
    (∫ x : ℝ in 0..2*Real.pi, mode k (x : ℂ))=0 := by
  have hc : Complex.I*(k : ℂ)≠0 := mul_ne_zero Complex.I_ne_zero (by exact_mod_cast hk)
  have hp : mode k ((2*Real.pi : ℝ) : ℂ)=mode k 0 := by
    simpa only [zero_add] using mode_periodic k 0
  change (∫ x : ℝ in 0..2*Real.pi, Complex.exp ((Complex.I*(k : ℂ))*(x : ℂ)))=0
  rw [integral_exp_mul_complex hc]
  change (mode k ((2*Real.pi : ℝ) : ℂ)-mode k (0 : ℂ))/(Complex.I*(k : ℂ))=0
  rw [hp,sub_self,zero_div]

theorem quotient_term_integral_zero (a : ℤ → ℂ) (ω : ℝ) (k : ℤ) :
    (∫ x : ℝ in 0..2*Real.pi, quotient a ω k*mode k (x : ℂ))=0 := by
  by_cases hk : k=0
  · simp [hk]
  · rw [intervalIntegral.integral_const_mul,mode_integral_zero hk,mul_zero]

theorem solution_mean_zero {a : ℤ → ℂ} {ω r K C : ℝ}
    (hr : 0<r) (hK : 0≤K) (hC : 0≤C)
    (ha : ∀ k : ℤ, ‖a k‖≤K*Real.exp (-r*(k.natAbs : ℝ)))
    (hd : ∀ k : ℤ, k≠0 → ‖(divisor ω k)⁻¹‖≤C*(k.natAbs : ℝ)^2) :
    fourierInputCoeff (solution a ω) 0=0 := by
  have hh := intervalIntegral.hasSum_integral_of_dominated_convergence
    (μ := volume) (a := 0) (b := 2*Real.pi)
    (F := fun k : ℤ => fun x : ℝ => quotient a ω k*mode k (x : ℂ))
    (f := fun x : ℝ => solution a ω (x : ℂ))
    (fun k _ => (K*C)*majorant r k)
    (fun k => (((mode_differentiable k).continuous.comp Complex.continuous_ofReal).const_mul
      (quotient a ω k)).aestronglyMeasurable)
    (fun k => ae_of_all _ (fun x _ => by
      simpa only [sub_zero] using quotient_term_bound (σ := 0) hK hC ha hd
        (show |(x : ℂ).im|≤0 by simp) k))
    (ae_of_all _ (fun _ _ => (majorant_summable hr).mul_left (K*C)))
    intervalIntegrable_const
    (ae_of_all _ (fun x _ => (quotient_summable hK hC hr ha hd
      (show |(x : ℂ).im|≤0 by simp)).hasSum))
  have hi : (∫ x : ℝ in 0..2*Real.pi, solution a ω (x : ℂ))=0 := by
    simpa only [quotient_term_integral_zero,tsum_zero] using hh.tsum_eq.symm
  rw [fourierInputCoeff_zero,hi,smul_zero]

theorem actual_solution_mean_zero {f : ℂ → ℂ} {ω r K C : ℝ} (hr : 0<r)
    (hf : DifferentiableOn ℂ f (strip r))
    (hp : ∀ z∈strip r, f (z+((2*Real.pi : ℝ) : ℂ))=f z)
    (hb : ∀ z∈strip r, ‖f z‖≤K) (hC : 0≤C)
    (hd : ∀ k : ℤ, k≠0 → ‖(divisor ω k)⁻¹‖≤C*(k.natAbs : ℝ)^2) :
    fourierInputCoeff (solution (fourierInputCoeff f) ω) 0=0 := by
  have hK : 0≤K := (norm_nonneg (f 0)).trans (hb 0 (by simpa [strip] using hr))
  exact solution_mean_zero hr hK hC (fourierInputCoeff_decay hr hf hp hb) hd

end ABCFlow.Cohomological

