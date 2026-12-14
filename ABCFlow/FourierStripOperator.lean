/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.FourierSolutionMean

/-! A small actual-function interface for repeated cohomological solves.
Bounds are on open strips; every quantitative solve retains its width loss. -/
set_option autoImplicit false
noncomputable section
open MeasureTheory

namespace ABCFlow.Cohomological

def mean (f : ℂ → ℂ) : ℂ := fourierInputCoeff f 0
def solve (f : ℂ → ℂ) (ω : ℝ) : ℂ → ℂ := solution (fourierInputCoeff f) ω

structure StripInput (f : ℂ → ℂ) (r K : ℝ) : Prop where
  differentiable : DifferentiableOn ℂ f (strip r)
  periodic : ∀ z∈strip r, f (z+((2*Real.pi : ℝ) : ℂ))=f z
  bound : ∀ z∈strip r, ‖f z‖≤K

structure RotationEstimate (ω C : ℝ) : Prop where
  nonneg : 0≤C
  nonresonant : ∀ k : ℤ, k≠0 → divisor ω k≠0
  inverse_bound : ∀ k : ℤ, k≠0 → ‖(divisor ω k)⁻¹‖≤C*(k.natAbs : ℝ)^2

theorem StripInput.nonneg {f : ℂ → ℂ} {r K : ℝ} (h : StripInput f r K)
    (hr : 0<r) : 0≤K :=
  (norm_nonneg (f 0)).trans (h.bound 0 (by simpa [strip] using hr))

theorem StripInput.trace_integrable {f : ℂ → ℂ} {r K : ℝ} (h : StripInput f r K)
    (hr : 0<r) : IntervalIntegrable (fun x : ℝ => f (x : ℂ)) volume 0 (2*Real.pi) := by
  apply ContinuousOn.intervalIntegrable
  exact h.differentiable.continuousOn.comp Complex.continuous_ofReal.continuousOn
    (fun x _ => by simpa [strip] using hr)

theorem mean_add {f g : ℂ → ℂ}
    (hf : IntervalIntegrable (fun x : ℝ => f (x : ℂ)) volume 0 (2*Real.pi))
    (hg : IntervalIntegrable (fun x : ℝ => g (x : ℂ)) volume 0 (2*Real.pi)) :
    mean (fun z => f z+g z)=mean f+mean g := by
  simp only [mean,fourierInputCoeff_zero,intervalIntegral.integral_add hf hg,smul_add]

theorem mean_const (c : ℂ) : mean (fun _ => c)=c := by
  simp only [mean,fourierInputCoeff_zero,intervalIntegral.integral_const,sub_zero,smul_smul]
  rw [one_div_mul_cancel (ne_of_gt (mul_pos (by norm_num) Real.pi_pos)),one_smul]

theorem mean_const_mul (c : ℂ) (f : ℂ → ℂ) :
    mean (fun z => c*f z)=c*mean f := by
  simp only [mean,fourierInputCoeff_zero,intervalIntegral.integral_const_mul,Complex.real_smul]
  ring

theorem StripInput.mean_bound {f : ℂ → ℂ} {r K : ℝ} (h : StripInput f r K)
    (hr : 0<r) : ‖mean f‖≤K := by
  simpa [mean] using fourierInputCoeff_decay hr h.differentiable h.periodic h.bound (0 : ℤ)

theorem StripInput.solve_spec {f : ℂ → ℂ} {ω r K C : ℝ}
    (h : StripInput f r K) (hr : 0<r) (hc : RotationEstimate ω C) :
    (∀ z∈strip r, AnalyticAt ℂ (solve f ω) z) ∧
    Function.Periodic (solve f ω) ((2*Real.pi : ℝ) : ℂ) ∧
    (∀ z∈strip r, solve f ω (z+(ω : ℂ))-solve f ω z=f z-mean f) ∧
    (∀ σ : ℝ, σ<r → r-σ≤1 → ∀ z : ℂ, |z.im|≤σ →
      ‖solve f ω z‖≤64*K*C/(r-σ)^3 ∧ ‖deriv (solve f ω) z‖≤1024*K*C/(r-σ)^4) ∧
    mean (solve f ω)=0 := by
  obtain ⟨ha,hp,he,hb⟩ := actual_solution_spec hr h.differentiable h.periodic h.bound
    hc.nonneg hc.nonresonant hc.inverse_bound
  exact ⟨ha,hp,he,hb,actual_solution_mean_zero hr h.differentiable h.periodic h.bound
    hc.nonneg hc.inverse_bound⟩

theorem StripInput.solve_input {f : ℂ → ℂ} {ω r s K C : ℝ}
    (h : StripInput f r K) (hr : 0<r) (hc : RotationEstimate ω C)
    (hs : s<r) (hw : r-s≤1) :
    StripInput (solve f ω) s (64*K*C/(r-s)^3) := by
  obtain ⟨ha,hp,_,hb,_⟩ := h.solve_spec hr hc
  exact ⟨fun z hz => (ha z (lt_trans hz hs)).differentiableAt.differentiableWithinAt,
    fun z _ => hp z,fun z hz => (hb s hs hw z hz.le).1⟩

end ABCFlow.Cohomological

