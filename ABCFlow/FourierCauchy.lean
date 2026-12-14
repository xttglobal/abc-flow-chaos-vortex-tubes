/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.FourierHolomorphic
import Mathlib.Analysis.Complex.Liouville

/-! A Cauchy estimate for the actual derivative of the explicit solution.
The entire closed Cauchy disk is justified inside the original strip. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Cohomological

theorem im_bound_of_mem_closedBall {z w : ℂ} {σ d : ℝ}
    (hz : |z.im|≤σ) (hw : w∈Metric.closedBall z d) : |w.im|≤σ+d := by
  have hn : ‖w-z‖≤d := by simpa only [Metric.mem_closedBall,dist_eq_norm] using hw
  calc
    |w.im| = |z.im+(w-z).im| := by simp
    _ ≤ |z.im|+|(w-z).im| := abs_add_le _ _
    _ ≤ σ+d := add_le_add hz ((Complex.abs_im_le_norm _).trans hn)

theorem solution_deriv_norm {a : ℤ → ℂ} {ω r σ K C : ℝ} {z : ℂ}
    (hK : 0≤K) (hC : 0≤C) (hσ : σ<r) (hwidth : r-σ≤1)
    (ha : ∀ k : ℤ, ‖a k‖≤K*Real.exp (-r*(k.natAbs : ℝ)))
    (hd : ∀ k : ℤ, k≠0 → ‖(divisor ω k)⁻¹‖≤C*(k.natAbs : ℝ)^2)
    (hz : |z.im|≤σ) : ‖deriv (solution a ω) z‖≤1024*K*C/(r-σ)^4 := by
  let d : ℝ := (r-σ)/2
  have hdpos : 0<d := by dsimp [d]; linarith
  have hs : σ+d<r := by dsimp [d]; linarith
  have hwid : r-(σ+d)≤1 := by dsimp [d]; linarith
  have hb (w : ℂ) (hw : w∈Metric.closedBall z d) : |w.im|≤σ+d :=
    im_bound_of_mem_closedBall hz hw
  have hdisk : DifferentiableOn ℂ (solution a ω) (closure (Metric.ball z d)) := by
    intro w hw
    exact (solution_analyticAt hK hC ha hd
      ((hb w (Metric.closure_ball_subset_closedBall hw)).trans_lt hs)).differentiableAt.differentiableWithinAt
  have hh := Complex.norm_deriv_le_of_forall_mem_sphere_norm_le hdpos hdisk.diffContOnCl
    (fun w hw => solution_norm_cubic_loss hK hC hs hwid ha hd
      (hb w (Metric.sphere_subset_closedBall hw)))
  apply hh.trans_eq
  have he : r-(σ+d)=d := by dsimp [d]; ring
  rw [he]
  dsimp [d]
  field_simp
  <;> ring

end ABCFlow.Cohomological

