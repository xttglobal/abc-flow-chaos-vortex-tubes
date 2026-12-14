/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic
import Mathlib.Topology.Order.MonotoneContinuity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! Exact period averages for degree-one conjugacies. These are real-lift
identities; no choice of a rotation number modulo the period is made. -/
set_option autoImplicit false
noncomputable section
open MeasureTheory

namespace ABCFlow.RotationAverage

theorem periodic_shift_integral {p : ℝ → ℝ} {T : ℝ}
    (hp : Function.Periodic p T) (ω : ℝ) :
    (∫ u in 0..T, p (u+ω))=∫ u in 0..T, p u := by
  rw [intervalIntegral.integral_comp_add_right]
  simpa only [zero_add,add_zero,add_comm] using hp.intervalIntegral_add_eq ω 0

theorem degree_one_displacement_integral {q : ℝ → ℝ} {T : ℝ}
    (hq : Continuous q) (hdeck : ∀ u, q (u+T)=q u+T) (ω : ℝ) :
    (∫ u in 0..T, q (u+ω)-q u)=T*ω := by
  let p : ℝ → ℝ := fun u => q u-u
  have hp : Continuous p := hq.sub continuous_id
  have hper : Function.Periodic p T := by
    intro u
    dsimp [p]
    rw [hdeck]
    ring
  have hshift : Continuous (fun u => p (u+ω)) := hp.comp (continuous_id.add continuous_const)
  have he : (fun u => q (u+ω)-q u)=(fun u => ω+(p (u+ω)-p u)) := by
    funext u
    dsimp [p]
    ring
  rw [he,intervalIntegral.integral_add intervalIntegrable_const
    (hshift.intervalIntegrable _ _ |>.sub (hp.intervalIntegrable _ _)),
    intervalIntegral.integral_sub (hshift.intervalIntegrable _ _) (hp.intervalIntegrable _ _),
    periodic_shift_integral hper ω,sub_self,add_zero]
  simp only [intervalIntegral.integral_const,sub_zero,smul_eq_mul]

theorem inverse_deck (e : ℝ ≃o ℝ) {T : ℝ}
    (he : ∀ u, e (u+T)=e u+T) (u : ℝ) : e.symm (u+T)=e.symm u+T := by
  apply e.injective
  rw [e.apply_symm_apply,he,e.apply_symm_apply]

theorem conjugacy_difference_integral (h₁ h₂ : ℝ ≃o ℝ) {T ω₁ ω₂ : ℝ}
    {F₁ F₂ : ℝ → ℝ}
    (hdeck₁ : ∀ u, h₁ (u+T)=h₁ u+T) (hdeck₂ : ∀ u, h₂ (u+T)=h₂ u+T)
    (hc₁ : ∀ u, F₁ (h₁ u)=h₁ (u+ω₁)) (hc₂ : ∀ u, F₂ (h₂ u)=h₂ (u+ω₂)) :
    (∫ u in 0..T, h₁.symm (F₂ (h₂ u))-h₁.symm (F₁ (h₂ u)))=T*(ω₂-ω₁) := by
  let q : ℝ → ℝ := fun u => h₁.symm (h₂ u)
  have hq : Continuous q := h₁.symm.continuous.comp h₂.continuous
  have hqdeck (u : ℝ) : q (u+T)=q u+T := by
    dsimp [q]
    rw [hdeck₂,inverse_deck h₁ hdeck₁]
  have hfirst (θ : ℝ) : h₁.symm (F₁ θ)=h₁.symm θ+ω₁ := by
    have hh := hc₁ (h₁.symm θ)
    rw [h₁.apply_symm_apply] at hh
    rw [hh,h₁.symm_apply_apply]
  have he : (fun u => h₁.symm (F₂ (h₂ u))-h₁.symm (F₁ (h₂ u)))=
      (fun u => (q (u+ω₂)-q u)-ω₁) := by
    funext u
    rw [hc₂,hfirst]
    dsimp [q]
    ring
  have hdiff : Continuous (fun u : ℝ => q (u+ω₂)-q u) :=
    (hq.comp (continuous_id.add continuous_const)).sub hq
  rw [he,intervalIntegral.integral_sub (hdiff.intervalIntegrable _ _) intervalIntegrable_const,
    degree_one_displacement_integral hq hqdeck ω₂]
  simp only [intervalIntegral.integral_const,sub_zero,smul_eq_mul]
  ring

theorem conjugacy_difference_average (h₁ h₂ : ℝ ≃o ℝ) {T ω₁ ω₂ : ℝ}
    {F₁ F₂ : ℝ → ℝ} (hT : T≠0)
    (hdeck₁ : ∀ u, h₁ (u+T)=h₁ u+T) (hdeck₂ : ∀ u, h₂ (u+T)=h₂ u+T)
    (hc₁ : ∀ u, F₁ (h₁ u)=h₁ (u+ω₁)) (hc₂ : ∀ u, F₂ (h₂ u)=h₂ (u+ω₂)) :
    ω₂-ω₁=(1/T)*(∫ u in 0..T, h₁.symm (F₂ (h₂ u))-h₁.symm (F₁ (h₂ u))) := by
  rw [conjugacy_difference_integral h₁ h₂ hdeck₁ hdeck₂ hc₁ hc₂]
  field_simp

end ABCFlow.RotationAverage

