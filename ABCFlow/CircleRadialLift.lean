/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RadialDiskSeparation
import Mathlib.Algebra.Ring.Periodic

/-! Continuous periodic real radius functions descend to Circle. The actual
polar range is exactly the radial graph, with no choice of a continuous angle. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.CircleRadialLift

def radius {q : ℝ → ℝ} (hq : Function.Periodic q (2*Real.pi)) (w : Circle) : ℝ :=
  hq.lift (AddCircle.homeomorphCircle'.symm w)

theorem radius_exp {q : ℝ → ℝ} (hq : Function.Periodic q (2*Real.pi)) (θ : ℝ) :
    radius hq (Circle.exp θ)=q θ := by
  unfold radius
  rw [← AddCircle.homeomorphCircle'_apply_mk θ,Homeomorph.symm_apply_apply]
  exact Function.Periodic.lift_coe hq θ

theorem radius_continuous {q : ℝ → ℝ} (hq : Function.Periodic q (2*Real.pi))
    (hc : Continuous q) : Continuous (radius hq) := by
  have hlift : Continuous (hq.lift : AddCircle (2*Real.pi) → ℝ) := by
    unfold Function.Periodic.lift
    exact hc.quotient_liftOn' _
  exact hlift.comp AddCircle.homeomorphCircle'.symm.continuous

theorem forall_radius_iff {q : ℝ → ℝ} (hq : Function.Periodic q (2*Real.pi)) (P : ℝ → Prop) :
    (∀ w : Circle, P (radius hq w)) ↔ ∀ θ : ℝ, P (q θ) := by
  constructor
  · intro hh θ
    simpa only [radius_exp] using hh (Circle.exp θ)
  · intro hh w
    obtain ⟨θ,rfl⟩ := Circle.exp_surjective w
    rw [radius_exp]
    exact hh θ

theorem polar_range {q : ℝ → ℝ} (hq : Function.Periodic q (2*Real.pi)) :
    Set.range (fun θ : ℝ => q θ • (Circle.exp θ : ℂ))=RadialGeometry.graph (radius hq) := by
  ext z
  constructor
  · rintro ⟨θ,rfl⟩
    refine ⟨Circle.exp θ,?_⟩
    change radius hq (Circle.exp θ) • (Circle.exp θ : ℂ) = q θ • (Circle.exp θ : ℂ)
    rw [radius_exp]
  · rintro ⟨w,rfl⟩
    obtain ⟨θ,rfl⟩ := Circle.exp_surjective w
    refine ⟨θ,?_⟩
    change q θ • (Circle.exp θ : ℂ) = radius hq (Circle.exp θ) • (Circle.exp θ : ℂ)
    rw [radius_exp]

end ABCFlow.CircleRadialLift

