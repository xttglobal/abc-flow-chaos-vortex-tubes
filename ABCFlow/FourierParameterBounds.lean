/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.FourierParameterCoefficients
import Mathlib.Analysis.Complex.Liouville

/-! Uniform exponential bounds for actual coefficient families and their
actual complex parameter derivatives on justified Cauchy disks. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Cohomological

theorem coefficient_parameter_deriv_bound {a : ℤ → ℂ → ℂ} {P : Set ℂ}
    {r K η : ℝ} {y : ℂ} (hη : 0<η)
    (hball : Metric.closedBall y η⊆P)
    (ha : ∀ k, AnalyticOnNhd ℂ (a k) P)
    (hb : ∀ k y, y∈P → ‖a k y‖≤K*Real.exp (-r*(k.natAbs : ℝ))) (k : ℤ) :
    ‖deriv (a k) y‖≤(K/η)*Real.exp (-r*(k.natAbs : ℝ)) := by
  have hdisk : DifferentiableOn ℂ (a k) (closure (Metric.ball y η)) := by
    intro w hw
    exact (ha k w (hball (Metric.closure_ball_subset_closedBall hw))).differentiableAt.differentiableWithinAt
  apply (Complex.norm_deriv_le_of_forall_mem_sphere_norm_le hη hdisk.diffContOnCl
    (fun w hw => hb k w (hball (Metric.sphere_subset_closedBall hw)))).trans_eq
  ring

theorem actual_angle_slice_differentiable {f : (ℂ × ℂ) → ℂ} {r : ℝ} {P : Set ℂ}
    (hf : ContDiffOn ℂ 1 f (strip r×ˢP)) {y : ℂ} (hy : y∈P) :
    DifferentiableOn ℂ (fun z => f (z,y)) (strip r) :=
  hf.differentiableOn_one.comp (differentiable_id.prodMk (differentiable_const y)).differentiableOn
    (fun _ hz => ⟨hz,hy⟩)

theorem actual_coefficient_uniform_decay {f : (ℂ × ℂ) → ℂ} {r K : ℝ} {P : Set ℂ}
    (hr : 0<r) (hf : ContDiffOn ℂ 1 f (strip r×ˢP))
    (hp : ∀ y∈P, ∀ z∈strip r, f (z+((2*Real.pi : ℝ) : ℂ),y)=f (z,y))
    (hb : ∀ z∈strip r, ∀ y∈P, ‖f (z,y)‖≤K)
    (k : ℤ) {y : ℂ} (hy : y∈P) :
    ‖fourierInputCoeff (fun z => f (z,y)) k‖≤K*Real.exp (-r*(k.natAbs : ℝ)) :=
  fourierInputCoeff_decay hr (actual_angle_slice_differentiable hf hy) (hp y hy)
    (fun z hz => hb z hz y hy) k

theorem actual_coefficient_parameter_deriv_bound {f : (ℂ × ℂ) → ℂ}
    {r K η : ℝ} {P : Set ℂ} {y : ℂ}
    (hr : 0<r) (hη : 0<η) (hP : IsOpen P) (hball : Metric.closedBall y η⊆P)
    (hf : ContDiffOn ℂ 1 f (strip r×ˢP))
    (hp : ∀ y∈P, ∀ z∈strip r, f (z+((2*Real.pi : ℝ) : ℂ),y)=f (z,y))
    (hb : ∀ z∈strip r, ∀ y∈P, ‖f (z,y)‖≤K) (k : ℤ) :
    ‖deriv (fun y => fourierInputCoeff (fun z => f (z,y)) k) y‖≤
      (K/η)*Real.exp (-r*(k.natAbs : ℝ)) :=
  coefficient_parameter_deriv_bound hη hball
    (actual_coefficient_parameter_analytic hr hP hf)
    (fun k _ hy => actual_coefficient_uniform_decay hr hf hp hb k hy) k

end ABCFlow.Cohomological

