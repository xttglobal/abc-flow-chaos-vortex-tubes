/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Complex.Liouville
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Calculus.FDeriv.Analytic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Explicit affine Taylor bounds on a retained closed complex disk.
Two mean-value estimates avoid a separate Taylor-integral construction. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.AffineRemainder

def affinePart (m : ℂ → ℂ) (c y : ℂ) : ℂ := m c+deriv m c*(y-c)

theorem second_deriv_bound {m : ℂ → ℂ} {c w : ℂ} {P : Set ℂ} {b R K : ℝ}
    (hbR : b<R) (hm : AnalyticOnNhd ℂ m P) (hRP : Metric.closedBall c R⊆P)
    (hK : ∀ z∈Metric.closedBall c R, ‖m z‖≤K) (hw : w∈Metric.closedBall c b) :
    ‖deriv (deriv m) w‖≤2*K/(R-b)^2 := by
  have hdisc : Metric.closedBall w (R-b)⊆Metric.closedBall c R := by
    apply Metric.closedBall_subset_closedBall'
    have hd : dist w c≤b := hw
    linarith
  have hdiff : DifferentiableOn ℂ m (closure (Metric.ball w (R-b))) := by
    intro z hz
    exact (hm z (hRP (hdisc (Metric.closure_ball_subset_closedBall hz)))).differentiableAt.differentiableWithinAt
  have hh := Complex.norm_iteratedDeriv_le_of_forall_mem_sphere_norm_le 2 (sub_pos.mpr hbR)
    hdiff.diffContOnCl (fun z hz => hK z (hdisc (Metric.sphere_subset_closedBall hz)))
  have htwo : iteratedDeriv 2 m=deriv (deriv m) := by
    rw [show (2 : ℕ)=1+1 from rfl,iteratedDeriv_succ,iteratedDeriv_one]
  simpa [htwo,Nat.factorial] using hh

theorem deriv_difference_bound {m : ℂ → ℂ} {c x y : ℂ} {P : Set ℂ} {b R K : ℝ}
    (hbR : b<R) (hm : AnalyticOnNhd ℂ m P) (hRP : Metric.closedBall c R⊆P)
    (hK : ∀ z∈Metric.closedBall c R, ‖m z‖≤K)
    (hx : x∈Metric.closedBall c b) (hy : y∈Metric.closedBall c b) :
    ‖deriv m y-deriv m x‖≤(2*K/(R-b)^2)*‖y-x‖ := by
  have hSP : Metric.closedBall c b⊆P := (Metric.closedBall_subset_closedBall hbR.le).trans hRP
  exact (convex_closedBall c b).norm_image_sub_le_of_norm_deriv_le
    (fun w hw => (hm.deriv w (hSP hw)).differentiableAt)
    (fun w hw => second_deriv_bound hbR hm hRP hK hw) hx hy

theorem affine_remainder_bound {m : ℂ → ℂ} {c y : ℂ} {P : Set ℂ} {b R K : ℝ}
    (hb : 0≤b) (hbR : b<R) (hm : AnalyticOnNhd ℂ m P) (hRP : Metric.closedBall c R⊆P)
    (hK : ∀ z∈Metric.closedBall c R, ‖m z‖≤K) (hy : y∈Metric.closedBall c b) :
    ‖m y-affinePart m c y‖≤2*K*b^2/(R-b)^2 := by
  have hSP : Metric.closedBall c b⊆P := (Metric.closedBall_subset_closedBall hbR.le).trans hRP
  have hK0 : 0≤K := (norm_nonneg (m c)).trans (hK c (Metric.mem_closedBall_self (hb.trans hbR.le)))
  let M : ℝ := 2*K/(R-b)^2
  have hM : 0≤M := div_nonneg (mul_nonneg (by norm_num) hK0) (sq_nonneg _)
  have hcenter : c∈Metric.closedBall c b := Metric.mem_closedBall_self hb
  have hdiff (w : ℂ) (hw : w∈Metric.closedBall c b) : ‖deriv m w-deriv m c‖≤M*b := by
    apply (deriv_difference_bound hbR hm hRP hK hcenter hw).trans
    exact mul_le_mul_of_nonneg_left (by simpa only [Metric.mem_closedBall,dist_eq_norm] using hw) hM
  have hkder (w : ℂ) (hw : w∈Metric.closedBall c b) :
      HasDerivAt (fun z => m z-affinePart m c z) (deriv m w-deriv m c) w := by
    have hh : HasDerivAt (fun z => m z-affinePart m c z)
        (deriv m w-(0+deriv m c*1)) w :=
      (hm w (hSP hw)).differentiableAt.hasDerivAt.sub
        ((hasDerivAt_const w (m c)).add (((hasDerivAt_id w).sub_const c).const_mul (deriv m c)))
    simpa only [mul_one,zero_add] using hh
  have hv := (convex_closedBall c b).norm_image_sub_le_of_norm_hasDerivWithin_le
    (fun w hw => (hkder w hw).hasDerivWithinAt) hdiff hcenter hy
  have hc0 : m c-affinePart m c c=0 := by simp [affinePart]
  rw [hc0,sub_zero] at hv
  calc
    _ ≤ (M*b)*‖y-c‖ := hv
    _ ≤ (M*b)*b := mul_le_mul_of_nonneg_left
      (by simpa only [Metric.mem_closedBall,dist_eq_norm] using hy) (mul_nonneg hM hb)
    _ = _ := by dsimp [M]; ring

theorem affine_part_bound {m : ℂ → ℂ} {c y : ℂ} {P : Set ℂ} {b R K : ℝ}
    (hb : 0≤b) (hbR : b<R) (hm : AnalyticOnNhd ℂ m P) (hRP : Metric.closedBall c R⊆P)
    (hK : ∀ z∈Metric.closedBall c R, ‖m z‖≤K) (hy : y∈Metric.closedBall c b) :
    ‖affinePart m c y‖≤K+(K/R)*b := by
  have hR : 0<R := hb.trans_lt hbR
  have hc : c∈Metric.closedBall c R := Metric.mem_closedBall_self hR.le
  have hK0 : 0≤K := (norm_nonneg (m c)).trans (hK c hc)
  have hdiff : DifferentiableOn ℂ m (closure (Metric.ball c R)) := by
    intro w hw
    exact (hm w (hRP (Metric.closure_ball_subset_closedBall hw))).differentiableAt.differentiableWithinAt
  have hder := Complex.norm_deriv_le_of_forall_mem_sphere_norm_le hR hdiff.diffContOnCl
    (fun w hw => hK w (Metric.sphere_subset_closedBall hw))
  calc
    ‖affinePart m c y‖ ≤ ‖m c‖+‖deriv m c*(y-c)‖ := norm_add_le _ _
    _ = ‖m c‖+‖deriv m c‖*‖y-c‖ := by rw [norm_mul]
    _ ≤ _ := add_le_add (hK c hc) (mul_le_mul hder
      (by simpa only [Metric.mem_closedBall,dist_eq_norm] using hy) (norm_nonneg _)
      (div_nonneg hK0 hR.le))

end ABCFlow.AffineRemainder

