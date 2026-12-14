/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.FlowJointJet3
import ABCFlow.ScaledFlow

/-! Exact normalization of mixed time-space derivatives. The time component
of every direction is unchanged; only its spatial component acquires π. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow
open scoped ContDiff

def physicalJointChart : (ℝ × Space) →L[ℝ] (ℝ × Space) :=
  (ContinuousLinearMap.fst ℝ ℝ Space).prod (Real.pi • ContinuousLinearMap.snd ℝ ℝ Space)

@[simp] theorem physicalJointChart_apply (p : ℝ × Space) :
    physicalJointChart p = (p.1, Real.pi • p.2) := rfl

/-- This includes order zero and arbitrary mixed directions. It does not
replace their spatial scaling by an incorrect common factor π^n. -/
theorem scaledFlow_joint_iteratedFDeriv (n : ℕ) (p : ℝ × Space)
    (d : Fin n → ℝ × Space) :
    iteratedFDeriv ℝ n (fun q : ℝ × Space => scaledFlow q.1 q.2) p d =
      Real.pi⁻¹ • iteratedFDeriv ℝ n (fun q : ℝ × Space => coverFlow q.1 q.2)
        (p.1, Real.pi • p.2) (fun j => ((d j).1, Real.pi • (d j).2)) := by
  let F : ℝ × Space → Space := fun q => coverFlow q.1 q.2
  have hcomp : ContDiff ℝ n (F ∘ physicalJointChart) :=
    (coverFlow_contDiff_joint n).comp physicalJointChart.contDiff
  change iteratedFDeriv ℝ n (fun q => Real.pi⁻¹ • (F ∘ physicalJointChart) q) p d = _
  rw [iteratedFDeriv_const_smul_apply' hcomp.contDiffAt,
    physicalJointChart.iteratedFDeriv_comp_right (coverFlow_contDiff_joint n) p le_rfl]
  rfl

theorem scaledFlow_joint_fderiv_zero (x : Space) (a : ℝ) (u : Space) :
    fderiv ℝ (fun p : ℝ × Space => scaledFlow p.1 p.2) (0,x) (a,u) =
      a • scaledField x + u := by
  have he := scaledFlow_joint_iteratedFDeriv 1 (0,x) ![(a,u)]
  simp only [iteratedFDeriv_one_apply, Matrix.cons_val_zero] at he
  rw [he, coverFlow_joint_fderiv_apply]
  simp [scaledField, smul_add, smul_smul, Real.pi_ne_zero, mul_comm]

theorem scaledFlow_joint_second_zero_physical (x : Space) (a b : ℝ) (u v : Space) :
    iteratedFDeriv ℝ 2 (fun p : ℝ × Space => scaledFlow p.1 p.2) (0,x) ![(a,u),(b,v)] =
      Real.pi⁻¹ • (a • jacobian (Real.pi • x) (Real.pi • v) +
        b • jacobian (Real.pi • x) (Real.pi • u) +
        (a*b) • jacobian (Real.pi • x) (field (Real.pi • x))) := by
  rw [scaledFlow_joint_iteratedFDeriv]
  have he : (fun j : Fin 2 => ((![(a,u),(b,v)] j).1, Real.pi • (![(a,u),(b,v)] j).2)) =
      ![(a,Real.pi • u),(b,Real.pi • v)] := by
    funext j
    fin_cases j <;> rfl
  rw [he]
  rw [coverFlow_joint_second_zero]

theorem scaledFlow_joint_second_zero (x : Space) (a b : ℝ) (u v : Space) :
    iteratedFDeriv ℝ 2 (fun p : ℝ × Space => scaledFlow p.1 p.2) (0,x) ![(a,u),(b,v)] =
      a • jacobian (Real.pi • x) v + b • jacobian (Real.pi • x) u +
      (a*b) • jacobian (Real.pi • x) (scaledField x) := by
  rw [scaledFlow_joint_second_zero_physical]
  simp only [scaledField, map_smul, smul_add, smul_smul]
  have ha : Real.pi⁻¹ * (a * Real.pi) = a := by field_simp
  have hb : Real.pi⁻¹ * (b * Real.pi) = b := by field_simp
  rw [ha, hb, mul_comm Real.pi⁻¹ (a*b)]

/-- Exact cubic normalization, retaining physical field/Jacobian/Hessian
and explicitly scaled input vectors for downstream event-jet consumers. -/
theorem scaledFlow_joint_third_zero_physical (x : Space) (a b c : ℝ) (u v w : Space) :
    iteratedFDeriv ℝ 3 (fun p : ℝ × Space => scaledFlow p.1 p.2) (0,x)
      ![(c,w),(a,u),(b,v)] =
      Real.pi⁻¹ • (c • hessian (Real.pi • x) (Real.pi • u) (Real.pi • v) +
        a • (hessian (Real.pi • x) (c • field (Real.pi • x) + Real.pi • w) (Real.pi • v) +
          jacobian (Real.pi • x) (c • jacobian (Real.pi • x) (Real.pi • v))) +
        b • (hessian (Real.pi • x) (c • field (Real.pi • x) + Real.pi • w) (Real.pi • u) +
          jacobian (Real.pi • x) (c • jacobian (Real.pi • x) (Real.pi • u))) +
        (a*b) • (hessian (Real.pi • x) (c • field (Real.pi • x) + Real.pi • w)
            (field (Real.pi • x)) +
          jacobian (Real.pi • x) (jacobian (Real.pi • x)
            (c • field (Real.pi • x) + Real.pi • w)))) := by
  rw [scaledFlow_joint_iteratedFDeriv]
  have he : (fun j : Fin 3 => ((![(c,w),(a,u),(b,v)] j).1,
      Real.pi • (![(c,w),(a,u),(b,v)] j).2)) =
      ![(c,Real.pi • w),(a,Real.pi • u),(b,Real.pi • v)] := by
    funext j
    fin_cases j <;> rfl
  rw [he]
  rw [coverFlow_joint_third_zero]

end ABCFlow

