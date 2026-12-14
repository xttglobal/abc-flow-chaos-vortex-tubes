/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.JointFlow
import Mathlib.Analysis.Calculus.ImplicitFunction.Bivariate

/-!
# Derivatives of transverse local section events

The implicit event is an actual crossing of the ABC flow. Its derivative
includes the change in crossing time. A final theorem identifies the
implicit function locally with the already constructed `LocalSection`
hit time, including when that section's domain is not open.
-/

set_option autoImplicit false

namespace ABCFlow

open Filter Set
open scoped Topology

noncomputable def eventTimeDerivative (t : ℝ) (x : Space) : Space →L[ℝ] ℝ :=
  -(field (coverFlow t x) 2)⁻¹ • fderiv ℝ (fun y => coverFlow t y 2) x

noncomputable def eventPointDerivative (t : ℝ) (x : Space) : Space →L[ℝ] Space :=
  fderiv ℝ (coverFlow t) x +
    (eventTimeDerivative t x).smulRight (field (coverFlow t x))

theorem eventPointDerivative_apply (t : ℝ) (x u : Space) :
    eventPointDerivative t x u =
      (fderiv ℝ (coverFlow t) x) u -
        (((fderiv ℝ (fun y => coverFlow t y 2) x) u) / field (coverFlow t x) 2) •
          field (coverFlow t x) := by
  simp only [eventPointDerivative, eventTimeDerivative, add_apply,
    ContinuousLinearMap.smulRight_apply, smul_apply, smul_eq_mul, div_eq_mul_inv]
  rw [neg_mul, neg_smul, sub_eq_add_neg, mul_comm]

private theorem scalar_time_invertible {c : ℝ} (hc : c ≠ 0) :
    (ContinuousLinearMap.toSpanSingleton ℝ c).IsInvertible := by
  apply ContinuousLinearMap.IsInvertible.of_inverse
    (g := ContinuousLinearMap.toSpanSingleton ℝ c⁻¹)
  · ext
    simp [hc]
  · ext
    simp [hc]

private theorem scalar_time_inverse {c : ℝ} (hc : c ≠ 0) :
    (ContinuousLinearMap.toSpanSingleton ℝ c).inverse =
      ContinuousLinearMap.toSpanSingleton ℝ c⁻¹ := by
  apply ContinuousLinearMap.inverse_eq
  · ext
    simp [hc]
  · ext
    simp [hc]

private theorem event_spatial_derivative_continuous :
    Continuous (fun p : Space × ℝ => fderiv ℝ (fun y => coverFlow p.2 y 2) p.1) := by
  have he (p : Space × ℝ) : fderiv ℝ (fun y => coverFlow p.2 y 2) p.1 =
      (ContinuousLinearMap.proj 2).comp (fderiv ℝ (coverFlow p.2) p.1) := by
    simpa only [Function.comp_apply] using!
      ((hasFDerivAt_apply 2 (coverFlow p.2 p.1)).comp p.1
        (coverFlow_differentiable p.2 p.1).hasFDerivAt).fderiv
  simp_rw [he]
  exact continuous_const.clm_comp
    (coverFlow_fderiv_continuous_joint.comp (continuous_snd.prodMk continuous_fst))

private theorem event_time_derivative_continuous :
    Continuous (fun p : Space × ℝ =>
      ContinuousLinearMap.toSpanSingleton ℝ (field (coverFlow p.2 p.1) 2)) := by
  exact (ContinuousLinearMap.toSpanSingletonCLE : ℝ ≃L[ℝ] (ℝ →L[ℝ] ℝ)).continuous.comp
    ((continuous_apply 2).comp
      (field_continuous.comp (coverFlow.continuous continuous_snd continuous_fst)))

/-- Existence, local uniqueness and the exact derivative of a transverse
event at any physical time, without a first-return assumption. -/
theorem exists_differentiable_event (x : Space) (t : ℝ)
    (ht : field (coverFlow t x) 2 ≠ 0) :
    ∃ τ : Space → ℝ,
      τ x = t ∧ HasStrictFDerivAt τ (eventTimeDerivative t x) x ∧
      (∀ᶠ y in 𝓝 x, coverFlow (τ y) y 2 = coverFlow t x 2) ∧
      (∀ᶠ p : Space × ℝ in 𝓝 (x, t),
        coverFlow p.2 p.1 2 = coverFlow t x 2 ↔ τ p.1 = p.2) := by
  let f₁ := fun x t => fderiv ℝ (fun y => coverFlow t y 2) x
  let f₂ := fun x t => ContinuousLinearMap.toSpanSingleton ℝ (field (coverFlow t x) 2)
  have h₁ : ∀ᶠ p : Space × ℝ in 𝓝 (x, t),
      HasFDerivAt (fun y => coverFlow p.2 y 2) (f₁ p.1 p.2) p.1 :=
    Eventually.of_forall fun p =>
      ((differentiable_pi.mp (coverFlow_differentiable p.2)) 2 p.1).hasFDerivAt
  have h₂ : ∀ᶠ p : Space × ℝ in 𝓝 (x, t),
      HasFDerivAt (fun s => coverFlow s p.1 2) (f₂ p.1 p.2) p.2 :=
    Eventually.of_forall fun p => (coverFlow_coordinate_hasDerivAt p.1 p.2 2).hasFDerivAt
  have c₁ : ContinuousAt (Function.uncurry f₁) (x, t) :=
    event_spatial_derivative_continuous.continuousAt
  have c₂ : ContinuousAt (Function.uncurry f₂) (x, t) :=
    event_time_derivative_continuous.continuousAt
  have hi : (f₂ x t).IsInvertible := scalar_time_invertible ht
  let τ := implicitFunctionOfBivariate (f := fun x t => coverFlow t x 2)
    (u := (x, t)) (f₁ := f₁) (f₂ := f₂) h₁ h₂ c₁ c₂ hi
  have he := eventually_apply_eq_iff_implicitFunctionOfBivariate (f := fun x t => coverFlow t x 2)
    (u := (x, t)) (f₁ := f₁) (f₂ := f₂) h₁ h₂ c₁ c₂ hi
  refine ⟨τ, he.self_of_nhds.mp rfl, ?_,
    eventually_apply_implicitFunctionOfBivariate (f := fun x t => coverFlow t x 2)
    (u := (x, t)) (f₁ := f₁) (f₂ := f₂) h₁ h₂ c₁ c₂ hi, he⟩
  have hd := hasStrictFDerivAt_implicitFunctionOfBivariate (f := fun x t => coverFlow t x 2)
    (u := (x, t)) (f₁ := f₁) (f₂ := f₂) h₁ h₂ c₁ c₂ hi
  convert! hd using 1
  dsimp only [f₁, f₂]
  rw [scalar_time_inverse ht]
  ext u
  simp [eventTimeDerivative, mul_comm]

theorem eventPoint_hasStrictFDerivAt {τ : Space → ℝ} {x : Space} {t : ℝ}
    (hτ : HasStrictFDerivAt τ (eventTimeDerivative t x) x) (h0 : τ x = t) :
    HasStrictFDerivAt (fun y => coverFlow (τ y) y) (eventPointDerivative t x) x := by
  have h := (coverFlow_hasStrictFDerivAt_joint (τ x, x)).comp x
    (f := fun y => (τ y, y))
    (hτ.prodMk (hasStrictFDerivAt_id x))
  convert! h using 1
  rw [h0]
  ext u i
  simp [eventPointDerivative, add_comm]

namespace LocalSection

/-- The previously chosen hit time agrees locally on its domain with an
ambient differentiable event. No openness assumption on the domain is used. -/
theorem hitTime_has_differentiable_extension (P : LocalSection) (x : P.domain) :
    ∃ τ : Space → ℝ,
      τ x = P.hitTime x ∧
      HasStrictFDerivAt τ (eventTimeDerivative (P.hitTime x) x) x ∧
      (∀ᶠ y : P.domain in 𝓝 x, τ y = P.hitTime y) ∧
      HasStrictFDerivAt (fun y => coverFlow (τ y) y)
        (eventPointDerivative (P.hitTime x) x) x := by
  have hs : field (coverFlow (P.hitTime x) x) 2 ≠ 0 :=
    ne_of_gt (P.speed_pos.trans_le (P.hitPoint_speed x))
  obtain ⟨τ, h0, hd, _, he⟩ := exists_differentiable_event x (P.hitTime x) hs
  refine ⟨τ, h0, hd, ?_, eventPoint_hasStrictFDerivAt hd h0⟩
  have hc : Continuous (fun y : P.domain => ((y : Space), P.hitTime y)) :=
    continuous_subtype_val.prodMk P.hitTime_continuous
  filter_upwards [hc.continuousAt.eventually he] with y hy
  exact hy.mp ((P.hitTime_eq_level y).trans (P.hitTime_eq_level x).symm)

end LocalSection

end ABCFlow
