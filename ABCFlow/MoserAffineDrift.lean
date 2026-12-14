/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ComplexAffineDisk
import ABCFlow.MoserMeanAffine
import ABCFlow.MoserResidualEstimate

/-! Conditional drift control from real radial zeros. The geometric zero
premise remains explicit; this module does not transport graph intersection. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Moser
open Cohomological

theorem affine_drift_bound_of_radial_zeros {g : (ℂ × ℂ) → ℂ}
    {N : (ℂ × ℂ) → ℂ × ℂ} {ν γ c α β Q : ℝ}
    (hα : 0<α) (hβ : 0<β)
    (hres : ∀ p∈polydomain α β (c : ℂ),
      ‖driftResidual N ν γ (radialMeanAffine g (c : ℂ)) p‖≤Q)
    (hzero : ∀ y : ℝ, |y-c|<β → ∃ x : ℝ, radialResidual N ((x : ℂ),(y : ℂ))=0)
    {z : ℂ} (hz : z∈Metric.closedBall (c : ℂ) β) :
    ‖radialMeanAffine g (c : ℂ) z‖≤3*Q := by
  apply ComplexAffine.disk_bound_of_real_interval hβ
  · intro y hy
    obtain ⟨x,hx⟩ := hzero y hy
    have hp : ((x : ℂ),(y : ℂ))∈polydomain α β (c : ℂ) := by
      constructor
      · change |((x : ℂ)).im|<α
        simpa using hα
      · rw [Metric.mem_ball,dist_eq_norm,← Complex.ofReal_sub,Complex.norm_real,Real.norm_eq_abs]
        exact hy
    have hh := (norm_snd_le (driftResidual N ν γ (radialMeanAffine g (c : ℂ))
      ((x : ℂ),(y : ℂ)))).trans (hres _ hp)
    change ‖radialResidual N ((x : ℂ),(y : ℂ))-radialMeanAffine g (c : ℂ) (y : ℂ)‖≤Q at hh
    rw [hx,zero_sub,norm_neg] at hh
    exact hh
  · simpa only [Metric.mem_closedBall,dist_eq_norm] using hz

theorem residual_bound_of_radial_zeros {g : (ℂ × ℂ) → ℂ}
    {N : (ℂ × ℂ) → ℂ × ℂ} {ν γ c α β Q : ℝ}
    (hα : 0<α) (hβ : 0<β)
    (hres : ∀ p∈polydomain α β (c : ℂ),
      ‖driftResidual N ν γ (radialMeanAffine g (c : ℂ)) p‖≤Q)
    (hzero : ∀ y : ℝ, |y-c|<β → ∃ x : ℝ, radialResidual N ((x : ℂ),(y : ℂ))=0)
    {p : ℂ × ℂ} (hp : p∈polydomain α β (c : ℂ)) :
    ‖(angularResidual N ν γ p,radialResidual N p)‖≤4*Q := by
  have hm := affine_drift_bound_of_radial_zeros hα hβ hres hzero (Metric.ball_subset_closedBall hp.2)
  have he : (angularResidual N ν γ p,radialResidual N p)=
      driftResidual N ν γ (radialMeanAffine g (c : ℂ)) p+(0,radialMeanAffine g (c : ℂ) p.2) := by
    ext <;> simp [driftResidual]
  rw [he]
  have hh : ‖((0,radialMeanAffine g (c : ℂ) p.2) : ℂ × ℂ)‖≤3*Q := by simpa using hm
  exact ((norm_add_le _ _).trans (add_le_add (hres p hp) hh)).trans_eq (by ring)

end ABCFlow.Moser

