/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Normed.Group.Uniform
import Mathlib.Analysis.Normed.Group.Real
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.Order.MonotoneContinuity
import Mathlib.Order.Hom.Set
import Mathlib.Algebra.Ring.Periodic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! A real near-identity angular map and its actual
horizontal graph. No quotient-circle or polar-chart identification is made here. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal

namespace ABCFlow.RealAngleGraph

def angle (u : ℝ → ℝ) (x : ℝ) : ℝ := x+u x

theorem angle_strictMono {u : ℝ → ℝ} {κ : ℝ≥0}
    (hu : LipschitzWith κ u) (hκ : κ<1) : StrictMono (angle u) := by
  intro x y hxy
  have hh := lipschitzWith_iff_norm_sub_le.mp hu y x
  rw [Real.norm_eq_abs,Real.norm_eq_abs,abs_of_pos (sub_pos.mpr hxy)] at hh
  have hlower := (abs_le.mp hh).1
  have hk : (κ : ℝ)<1 := hκ
  have hpos := mul_pos (sub_pos.mpr hk) (sub_pos.mpr hxy)
  dsimp [angle]
  nlinarith

theorem angle_surjective {u : ℝ → ℝ} {B : ℝ}
    (hu : Continuous u) (hb : ∀ x, |u x|≤B) : Function.Surjective (angle u) := by
  have hB : 0≤B := (abs_nonneg (u 0)).trans (hb 0)
  intro t
  have hlr : t-B≤t+B := by linarith
  have hl : angle u (t-B)≤t := by
    have hh := (abs_le.mp (hb (t-B))).2
    dsimp [angle]
    linarith
  have hr : t≤angle u (t+B) := by
    have hh := (abs_le.mp (hb (t+B))).1
    dsimp [angle]
    linarith
  obtain ⟨x,_,hx⟩ := intermediate_value_Icc hlr (continuous_id.add hu).continuousOn ⟨hl,hr⟩
  exact ⟨x,hx⟩

def angleEquiv {u : ℝ → ℝ} {κ : ℝ≥0} {B : ℝ}
    (hu : LipschitzWith κ u) (hκ : κ<1) (hb : ∀ x, |u x|≤B) : ℝ ≃o ℝ :=
  StrictMono.orderIsoOfSurjective (angle u) (angle_strictMono hu hκ)
    (angle_surjective hu.continuous hb)

theorem angleEquiv_spec {u : ℝ → ℝ} {κ : ℝ≥0} {B : ℝ}
    (hu : LipschitzWith κ u) (hκ : κ<1) (hb : ∀ x, |u x|≤B) :
    (angleEquiv hu hκ hb : ℝ → ℝ)=angle u ∧ Continuous (angleEquiv hu hκ hb).symm :=
  ⟨rfl,(angleEquiv hu hκ hb).symm.continuous⟩

theorem inverse_deck {u : ℝ → ℝ} {τ : ℝ} (e : ℝ ≃o ℝ)
    (he : ∀ x, e x=x+u x) (hperiod : Function.Periodic u τ) (θ : ℝ) :
    e.symm (θ+τ)=e.symm θ+τ := by
  have hdeck (x : ℝ) : e (x+τ)=e x+τ := by
    rw [he,he,hperiod x]
    ring
  apply e.injective
  rw [e.apply_symm_apply,hdeck,e.apply_symm_apply]

def radial (e : ℝ ≃o ℝ) (v : ℝ → ℝ) (y θ : ℝ) : ℝ := y+v (e.symm θ)

theorem radial_continuous (e : ℝ ≃o ℝ) {v : ℝ → ℝ} (hv : Continuous v) (y : ℝ) :
    Continuous (radial e v y) := continuous_const.add (hv.comp e.symm.continuous)

theorem radial_periodic {u v : ℝ → ℝ} {τ : ℝ} (e : ℝ ≃o ℝ)
    (he : ∀ x, e x=x+u x) (hu : Function.Periodic u τ) (hv : Function.Periodic v τ) (y : ℝ) :
    Function.Periodic (radial e v y) τ := by
  intro θ
  simp only [radial,inverse_deck e he hu]
  exact congrArg (fun w => y+w) (hv (e.symm θ))

theorem radial_bounds (e : ℝ ≃o ℝ) {v : ℝ → ℝ} {B : ℝ}
    (hb : ∀ x, |v x|≤B) (y θ : ℝ) : y-B≤radial e v y θ ∧ radial e v y θ≤y+B := by
  have hh := abs_le.mp (hb (e.symm θ))
  dsimp [radial]
  constructor <;> linarith

theorem horizontal_range {u v : ℝ → ℝ} (e : ℝ ≃o ℝ)
    (he : ∀ x, e x=x+u x) (y : ℝ) :
    Set.range (fun x => (x+u x,y+v x))=Set.range (fun θ => (θ,radial e v y θ)) := by
  ext p
  constructor
  · rintro ⟨x,rfl⟩
    refine ⟨e x,?_⟩
    change (e x,y+v (e.symm (e x)))=(x+u x,y+v x)
    rw [e.symm_apply_apply,he x]
  · rintro ⟨θ,rfl⟩
    refine ⟨e.symm θ,?_⟩
    change (e.symm θ+u (e.symm θ),y+v (e.symm θ))=(θ,radial e v y θ)
    rw [← he (e.symm θ),e.apply_symm_apply]
    rfl

end ABCFlow.RealAngleGraph

