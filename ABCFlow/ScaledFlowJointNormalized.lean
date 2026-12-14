/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ScaledFlowJointJet

/-! Exact normalized cubic time-space jet of the scaled ABC flow.
The four terms and all ordered directions agree with the physical joint jet.
No endpoint, enclosure, closing, or numerical premise is used.
-/
set_option autoImplicit false
noncomputable section

namespace ABCFlow

theorem hessian_smul_left (x : Space) (r : ℝ) (u v : Space) :
    hessian x (r • u) v = r • hessian x u v := by
  rw [hessian_symmetric, map_smul, hessian_symmetric x v u]

theorem scaledFlow_joint_third_zero (x : Space) (a b c : ℝ) (u v w : Space) :
    iteratedFDeriv ℝ 3 (fun p : ℝ × Space => scaledFlow p.1 p.2) (0,x)
      ![(c,w),(a,u),(b,v)] =
      let D := jacobian (Real.pi • x)
      let E := fun U V : Space => Real.pi • hessian (Real.pi • x) U V
      let f := scaledField x
      let Y := c • f + w
      c • E u v +
        a • (E Y v + D (c • D v)) +
        b • (E Y u + D (c • D u)) +
        (a*b) • (E Y f + D (D Y)) := by
  let D := jacobian (Real.pi • x)
  let E := fun U V : Space => Real.pi • hessian (Real.pi • x) U V
  let f := scaledField x
  let Y := c • f + w
  let R := c • E u v + a • (E Y v + D (c • D v)) +
    b • (E Y u + D (c • D u)) + (a*b) • (E Y f + D (D Y))
  have hfield : field (Real.pi • x) = Real.pi • f := by
    simp [f, scaledField, smul_smul, Real.pi_ne_zero]
  have hY : c • field (Real.pi • x) + Real.pi • w = Real.pi • Y := by
    rw [hfield]
    simp only [Y, smul_add, smul_smul]
    rw [mul_comm c Real.pi]
  change iteratedFDeriv ℝ 3 (fun p : ℝ × Space => scaledFlow p.1 p.2) (0,x)
    ![(c,w),(a,u),(b,v)] = R
  rw [scaledFlow_joint_third_zero_physical]
  calc
    _ = Real.pi⁻¹ • (Real.pi • R) := by
      congr 1
      rw [hY, hfield]
      dsimp only [R, E, D]
      simp only [hessian_smul_left, map_smul, smul_add, smul_smul]
      simp only [mul_comm, mul_left_comm, mul_assoc]
    _ = R := by simp [smul_smul, Real.pi_ne_zero]

end ABCFlow

