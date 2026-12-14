/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ContractingCohomology
import Mathlib.Topology.Homeomorph.Defs
import Mathlib.Tactic.FieldSimp

/-! The expanding direction uses a contraction over the inverse homeomorphism.
The minus sign in the inhomogeneous term is essential. Signed multipliers
are allowed; expansion is expressed by an absolute reciprocal bound.
-/
set_option autoImplicit false
namespace ABCFlow.ExpandingCohomology
noncomputable section
open scoped BoundedContinuousFunction
variable {X : Type*} [TopologicalSpace X] [CompactSpace X]

def inverseCoefficient (P : X ≃ₜ X) (a : X →ᵇ ℝ) (ha : ∀ x, a x ≠ 0) : X →ᵇ ℝ :=
  BoundedContinuousFunction.mkOfCompact
    ⟨fun x => (a (P.symm x))⁻¹,
      (a.continuous.comp P.symm.continuous).inv₀ (fun x => ha (P.symm x))⟩

def inverseTerm (P : X ≃ₜ X) (a b : X →ᵇ ℝ) (ha : ∀ x, a x ≠ 0) : X →ᵇ ℝ :=
  -(b.compContinuous ⟨P.symm, P.symm.continuous⟩) * inverseCoefficient P a ha

omit [TopologicalSpace X] [CompactSpace X] in
theorem scalar_equation_iff {a b x y : ℝ} (ha : a ≠ 0) :
    y = b + a * x ↔ x = -b * a⁻¹ + a⁻¹ * y := by
  constructor <;> intro h
  · field_simp [ha]
    nlinarith
  · field_simp [ha] at h
    nlinarith

theorem equation_iff (P : X ≃ₜ X) (a b f : X →ᵇ ℝ) (ha : ∀ x, a x ≠ 0) :
    (∀ x, f x = b x + a x * f (P x)) ↔
      (∀ y, f y = inverseTerm P a b ha y + inverseCoefficient P a ha y * f (P.symm y)) := by
  constructor
  · intro hf y
    have hh := (scalar_equation_iff (ha (P.symm y))).mp (hf (P.symm y))
    simpa only [inverseTerm, inverseCoefficient, BoundedContinuousFunction.mul_apply,
      BoundedContinuousFunction.neg_apply, BoundedContinuousFunction.compContinuous_apply,
      BoundedContinuousFunction.mkOfCompact_apply, ContinuousMap.coe_mk,
      P.apply_symm_apply] using hh
  · intro hf x
    have hh := (scalar_equation_iff (ha x)).mpr
      (show f (P x) = -b x * (a x)⁻¹ + (a x)⁻¹ * f x by
        simpa only [inverseTerm, inverseCoefficient, BoundedContinuousFunction.mul_apply,
          BoundedContinuousFunction.neg_apply, BoundedContinuousFunction.compContinuous_apply,
          BoundedContinuousFunction.mkOfCompact_apply, ContinuousMap.coe_mk,
          Homeomorph.symm_apply_apply] using hf (P x))
    exact hh

/-- Uniformly expanding multipliers admit a unique bounded continuous
flow-direction correction as well. -/
theorem exists_unique_solution (P : X ≃ₜ X) (a b : X →ᵇ ℝ) (ha : ∀ x, a x ≠ 0)
    {q : NNReal} (hq : q < 1) (hbound : ∀ x, |(a x)⁻¹| ≤ q) :
    ∃! f : X →ᵇ ℝ, ∀ x, f x = b x + a x * f (P x) := by
  obtain ⟨f, hf, huniq⟩ := ContractingCohomology.exists_unique_solution
    ⟨P.symm, P.symm.continuous⟩ (inverseCoefficient P a ha) (inverseTerm P a b ha) hq
    (fun x => hbound (P.symm x))
  refine ⟨f, (equation_iff P a b f ha).mpr hf, ?_⟩
  exact fun g hg => huniq g ((equation_iff P a b g ha).mp hg)

theorem inverseTerm_norm_bound (P : X ≃ₜ X) (a b : X →ᵇ ℝ) (ha : ∀ x, a x ≠ 0)
    {q : NNReal} (hbound : ∀ x, |(a x)⁻¹| ≤ q) :
    ‖inverseTerm P a b ha‖ ≤ (q : ℝ) * ‖b‖ := by
  apply (BoundedContinuousFunction.norm_le (mul_nonneg q.coe_nonneg (norm_nonneg b))).mpr
  intro x
  change ‖-b (P.symm x) * (a (P.symm x))⁻¹‖ ≤ (q : ℝ) * ‖b‖
  rw [norm_mul, norm_neg, Real.norm_eq_abs ((a (P.symm x))⁻¹), mul_comm]
  exact mul_le_mul (hbound _) (b.norm_coe_le_norm _) (norm_nonneg _) q.coe_nonneg

theorem solution_norm_bound (P : X ≃ₜ X) (a b f : X →ᵇ ℝ) (ha : ∀ x, a x ≠ 0)
    {q : NNReal} (hq : q < 1) (hbound : ∀ x, |(a x)⁻¹| ≤ q)
    (hf : ∀ x, f x = b x + a x * f (P x)) :
    ‖f‖ ≤ (q : ℝ) * ‖b‖ / (1 - (q : ℝ)) := by
  have hh := ContractingCohomology.solution_norm_bound ⟨P.symm, P.symm.continuous⟩
    (inverseCoefficient P a ha) (inverseTerm P a b ha) f hq
    (fun x => hbound (P.symm x)) ((equation_iff P a b f ha).mp hf)
  exact hh.trans (div_le_div_of_nonneg_right (inverseTerm_norm_bound P a b ha hbound)
    (by have hq' : (q : ℝ) < 1 := hq; linarith))

end
end ABCFlow.ExpandingCohomology
