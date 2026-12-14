/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.AnalyticInvariantLift
import ABCFlow.MoserLimitPolar

/-! An actual analytic invariant lift gives a closed embedded invariant circle.
The Circle coordinate is the input phase and retains the exact given rotation. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Moser
open Cohomological RealPair

variable {K : ℂ → ℂ} {ω : ℝ} {M : (ℂ × ℂ) → ℂ × ℂ} {D : Set (ℂ × ℂ)}
variable (L : AnalyticInvariantLift K ω M D)

theorem AnalyticInvariantLift.separation {w v : ℂ}
    (hw : w ∈ strip L.width) (hv : v ∈ strip L.width) :
    (1/2)*‖w-v‖ ≤ ‖L.curve w-L.curve v‖ := by
  have hd := L.lip w hw v hv
  have hh := norm_sub_le (L.curve w-L.curve v)
    ((L.curve w-(w,(L.center : ℂ)))-(L.curve v-(v,(L.center : ℂ))))
  have he : (L.curve w-L.curve v)-
      ((L.curve w-(w,(L.center : ℂ)))-(L.curve v-(v,(L.center : ℂ))))=
      (w,(L.center : ℂ))-(v,(L.center : ℂ)) := by abel
  rw [he] at hh
  have hn : ‖(w,(L.center : ℂ))-(v,(L.center : ℂ))‖=‖w-v‖ := by simp [Prod.norm_def]
  rw [hn] at hh
  linarith

theorem AnalyticInvariantLift.injOn : Set.InjOn L.curve (strip L.width) := by
  intro w hw v hv he
  have hh := L.separation hw hv
  rw [he, sub_self, norm_zero] at hh
  have hn : ‖w-v‖=0 := by linarith [norm_nonneg (w-v)]
  exact sub_eq_zero.mp (norm_eq_zero.mp hn)

def AnalyticInvariantLift.planarParam (u : ℝ) : ℂ := polarReal (L.curve (u : ℂ))

theorem AnalyticInvariantLift.planar_param_continuous : Continuous L.planarParam := by
  have hc : Continuous (fun u : ℝ => L.curve (u : ℂ)) := by
    apply continuous_iff_continuousAt.mpr
    intro u
    exact (L.analytic.continuousOn.continuousAt
      ((strip_open L.width).mem_nhds (L.real_angle_mem u))).comp
        Complex.continuous_ofReal.continuousAt
  exact polarReal_continuous.comp hc

theorem AnalyticInvariantLift.planar_param_periodic : Function.Periodic L.planarParam (2*Real.pi) := by
  intro u
  have hh := L.deck (1 : ℤ) _ (L.real_angle_mem u)
  simp only [Int.cast_one, one_mul] at hh
  change polarReal (L.curve ((u+2*Real.pi : ℝ) : ℂ))=polarReal (L.curve (u : ℂ))
  rw [Complex.ofReal_add, hh]
  simpa only [Int.cast_one, one_mul] using polarReal_int_translate (L.curve (u : ℂ)) (1 : ℤ)

theorem AnalyticInvariantLift.planar_param_fibers {u v : ℝ}
    (he : L.planarParam u=L.planarParam v) : Circle.exp u=Circle.exp v := by
  obtain ⟨k,hk⟩ := polarReal_eq_deck (L.real u) (L.real v) (L.radial_pos u) (L.radial_pos v) he
  have hd := L.deck k _ (L.real_angle_mem v)
  have heq : (u : ℂ)=((v+(k : ℝ)*(2*Real.pi) : ℝ) : ℂ) :=
    L.injOn (L.real_angle_mem u) (L.real_angle_mem _) (by
      rw [Complex.ofReal_add]
      exact hk.trans hd.symm)
  exact Circle.exp_eq_exp.mpr ⟨k, Complex.ofReal_injective heq⟩

def AnalyticInvariantLift.invariantCircle (w : Circle) : ℂ :=
  L.planar_param_periodic.lift (AddCircle.homeomorphCircle'.symm w)

theorem AnalyticInvariantLift.invariant_circle_exp (u : ℝ) :
    L.invariantCircle (Circle.exp u)=L.planarParam u := by
  unfold invariantCircle
  rw [← AddCircle.homeomorphCircle'_apply_mk u, Homeomorph.symm_apply_apply]
  exact Function.Periodic.lift_coe L.planar_param_periodic u

theorem AnalyticInvariantLift.invariant_circle_continuous : Continuous L.invariantCircle := by
  have hh : Continuous (L.planar_param_periodic.lift : AddCircle (2*Real.pi) → ℂ) := by
    unfold Function.Periodic.lift
    exact L.planar_param_continuous.quotient_liftOn' _
  exact hh.comp AddCircle.homeomorphCircle'.symm.continuous

theorem AnalyticInvariantLift.invariant_circle_injective : Function.Injective L.invariantCircle := by
  intro w v he
  obtain ⟨u,rfl⟩ := Circle.exp_surjective w
  obtain ⟨t,rfl⟩ := Circle.exp_surjective v
  rw [L.invariant_circle_exp u, L.invariant_circle_exp t] at he
  exact L.planar_param_fibers he

theorem AnalyticInvariantLift.invariant_circle_embedding : Topology.IsClosedEmbedding L.invariantCircle :=
  L.invariant_circle_continuous.isClosedEmbedding L.invariant_circle_injective

theorem AnalyticInvariantLift.invariant_circle_conjugacy (w : Circle) :
    K (L.invariantCircle w)=L.invariantCircle (w*Circle.exp ω) := by
  obtain ⟨u,rfl⟩ := Circle.exp_surjective w
  rw [← Circle.exp_add, L.invariant_circle_exp u, L.invariant_circle_exp (u+ω)]
  exact L.planar_invariant u

theorem AnalyticInvariantLift.invariant_circle_range :
    K '' Set.range L.invariantCircle=Set.range L.invariantCircle := by
  ext p
  constructor
  · rintro ⟨q,⟨w,rfl⟩,rfl⟩
    exact ⟨w*Circle.exp ω,(L.invariant_circle_conjugacy w).symm⟩
  · rintro ⟨w,rfl⟩
    refine ⟨L.invariantCircle (w*(Circle.exp ω)⁻¹),⟨w*(Circle.exp ω)⁻¹,rfl⟩,?_⟩
    rw [L.invariant_circle_conjugacy]
    simp only [mul_assoc, inv_mul_cancel, mul_one]

end ABCFlow.Moser

