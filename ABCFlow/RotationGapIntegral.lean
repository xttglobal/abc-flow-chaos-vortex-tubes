/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RotationAverage
import Mathlib.MeasureTheory.Integral.IntervalIntegral.IntegrationByParts
import Mathlib.Analysis.Normed.Group.Uniform
import Mathlib.Tactic.Linarith

/-! Rotation frequency controlled by an integrated nonnegative angular gap.
The substitution uses the second parametrization; the inverse bound uses the first. -/
set_option autoImplicit false
noncomputable section
open MeasureTheory
open scoped NNReal

namespace ABCFlow.RotationAverage

theorem periodic_gap_comp_integral_le {T : ℝ} (hT : 0<T) {g : ℝ → ℝ}
    (hg : Continuous g) (hg0 : ∀ u, 0≤g u) (hgper : Function.Periodic g T)
    (h : ℝ ≃o ℝ) (hdeck : ∀ u, h (u+T)=h u+T) {h' : ℝ → ℝ}
    (hderiv : ∀ u, HasDerivAt h (h' u) u) (hh' : Continuous h')
    (hlower : ∀ u, 1/2≤h' u) :
    (∫ u in 0..T, g (h u))≤2*(∫ θ in 0..T, g θ) := by
  have hgc : Continuous (fun u => g (h u)) := hg.comp h.continuous
  have hprod : Continuous (fun u => g (h u)*h' u) := hgc.mul hh'
  have htwice : Continuous (fun u => 2*(g (h u)*h' u)) := continuous_const.mul hprod
  have hpoint (u : ℝ) : g (h u)≤2*(g (h u)*h' u) := by
    nlinarith [mul_le_mul_of_nonneg_left (hlower u) (hg0 (h u))]
  have hmono := intervalIntegral.integral_mono (μ := volume) hT.le (hgc.intervalIntegrable 0 T)
    (htwice.intervalIntegrable 0 T) hpoint
  have hsub := intervalIntegral.integral_comp_mul_deriv
    (a := 0) (b := T) (f := (h : ℝ → ℝ)) (f' := h') (g := g)
    (fun u _ => hderiv u) hh'.continuousOn hg
  have hend : h T=h 0+T := by simpa only [zero_add] using hdeck 0
  have hperiod : (∫ θ in h 0..h 0+T, g θ)=∫ θ in 0..T, g θ := by
    simpa only [zero_add] using hgper.intervalIntegral_add_eq (h 0) 0
  simp only [Function.comp_def] at hsub
  rw [hend,hperiod] at hsub
  rw [intervalIntegral.integral_const_mul,hsub] at hmono
  exact hmono

theorem rotation_gap_integral_bound (h₁ h₂ : ℝ ≃o ℝ)
    {T ω₁ ω₂ B : ℝ} {L : ℝ≥0} {F₁ F₂ g h₂' : ℝ → ℝ}
    (hT : 0<T) (hB : 0≤B)
    (hdeck₁ : ∀ u, h₁ (u+T)=h₁ u+T) (hdeck₂ : ∀ u, h₂ (u+T)=h₂ u+T)
    (hc₁ : ∀ u, F₁ (h₁ u)=h₁ (u+ω₁)) (hc₂ : ∀ u, F₂ (h₂ u)=h₂ (u+ω₂))
    (hLip : LipschitzWith L h₁.symm)
    (hg : Continuous g) (hg0 : ∀ u, 0≤g u) (hgper : Function.Periodic g T)
    (hderiv : ∀ u, HasDerivAt h₂ (h₂' u) u) (hh' : Continuous h₂')
    (hlower : ∀ u, 1/2≤h₂' u)
    (hgap : ∀ θ, |F₂ θ-F₁ θ|≤B*g θ) :
    |ω₂-ω₁|≤(2*(L : ℝ)*B/T)*(∫ θ in 0..T, g θ) := by
  have hmajor : Continuous (fun u => (L : ℝ)*B*g (h₂ u)) :=
    continuous_const.mul (hg.comp h₂.continuous)
  have hpoint (u : ℝ) : ‖h₁.symm (F₂ (h₂ u))-h₁.symm (F₁ (h₂ u))‖≤
      (L : ℝ)*B*g (h₂ u) := by
    have hh := lipschitzWith_iff_norm_sub_le.mp hLip (F₂ (h₂ u)) (F₁ (h₂ u))
    rw [Real.norm_eq_abs (F₂ (h₂ u)-F₁ (h₂ u))] at hh
    exact hh.trans ((mul_le_mul_of_nonneg_left (hgap (h₂ u)) L.coe_nonneg).trans_eq (by ring))
  have hb := intervalIntegral.norm_integral_le_of_norm_le (μ := volume) hT.le
    (Filter.Eventually.of_forall (fun u _ => hpoint u)) (hmajor.intervalIntegrable 0 T)
  rw [conjugacy_difference_integral h₁ h₂ hdeck₁ hdeck₂ hc₁ hc₂,
    Real.norm_eq_abs,abs_mul,abs_of_pos hT,intervalIntegral.integral_const_mul] at hb
  have hcomp := periodic_gap_comp_integral_le hT hg hg0 hgper h₂ hdeck₂ hderiv hh' hlower
  have hb' := hb.trans (mul_le_mul_of_nonneg_left hcomp (mul_nonneg L.coe_nonneg hB))
  calc
    _ ≤ ((L : ℝ)*B*(2*(∫ θ in 0..T, g θ)))/T :=
      (le_div_iff₀ hT).mpr (by simpa only [mul_comm] using hb')
    _ = _ := by ring

end ABCFlow.RotationAverage

