/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RotationRoofEquivariance
import ABCFlow.IrrationalCircleOrbit

/-! Positive-time dense orbits of the constant-mean flow and the exact
original physical tube. The frequency is in radians, normalized by 2π. -/
set_option autoImplicit false
noncomputable section
open Set
namespace ABCFlow.RotationRoofData
variable {D : CompactReturnData Circle} {ω : ℝ} (Q : RotationRoofData D ω)

theorem linearFlow_forward_dense (hω : Irrational (ω/(2*Real.pi)))
    (y : Circle × AddCircle (1 : ℝ)) :
    DenseRange (fun t : Ici (0 : ℝ) => Q.linearFlow t.val y) := by
  rintro ⟨v,b⟩
  let r : ℝ := AddCircle.equivIco (1 : ℝ) 0 (b-y.2)
  have hr : 0 ≤ r := (AddCircle.equivIco (1 : ℝ) 0 (b-y.2)).property.1
  have hrc : (r : AddCircle (1 : ℝ))=b-y.2 := AddCircle.coe_equivIco
  have hp (n : ℕ) : Circle.exp (ω*(n : ℝ))=(Circle.exp ω)^n := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [Nat.cast_succ,mul_add,mul_one,Circle.exp_add,ih,pow_succ]
  have hd := RotationDynamics.circle_rotation_dense hω (y.1*Circle.exp (ω*r))
  let Z := closure (range (fun t : Ici (0 : ℝ) => Q.linearFlow t.val y))
  have hc : IsClosed {w : Circle | (w,b) ∈ Z} :=
    isClosed_closure.preimage (continuous_id.prodMk continuous_const)
  refine hd.induction_on (p := fun w => (w,b) ∈ Z) v hc ?_
  intro n
  apply subset_closure
  refine ⟨⟨Q.mean*(r+(n : ℝ)),mul_nonneg Q.mean_pos.le (add_nonneg hr (Nat.cast_nonneg n))⟩,?_⟩
  have ht : Q.mean*(r+(n : ℝ))/Q.mean=r+(n : ℝ) :=
    mul_div_cancel_left₀ _ Q.mean_pos.ne'
  apply Prod.ext
  · change y.1*Circle.exp (ω*(Q.mean*(r+(n : ℝ))/Q.mean))=
      (y.1*Circle.exp (ω*r))*(Circle.exp ω)^n
    rw [ht,mul_add,Circle.exp_add,hp,mul_assoc]
  · change y.2+((Q.mean*(r+(n : ℝ))/Q.mean : ℝ) : AddCircle (1 : ℝ))=b
    have hn : (((n : ℝ) : AddCircle (1 : ℝ)))=0 :=
      (AddCircle.coe_eq_zero_iff (1 : ℝ)).mpr ⟨(n : ℤ),by simp [zsmul_eq_mul]⟩
    rw [ht,AddCircle.coe_add,hn,add_zero,hrc,add_sub_cancel]

include Q in
theorem tubeFlow_forward_dense (hω : Irrational (ω/(2*Real.pi))) (x : D.flowTube) :
    DenseRange (fun t : Ici (0 : ℝ) => D.tubeFlow t.val x) := by
  have hd := Q.tubeCoordinates.symm.surjective.denseRange.comp
    (Q.linearFlow_forward_dense hω (Q.tubeCoordinates x)) Q.tubeCoordinates.symm.continuous
  have he : Q.tubeCoordinates.symm ∘ (fun t : Ici (0 : ℝ) => Q.linearFlow t.val (Q.tubeCoordinates x))=
      (fun t : Ici (0 : ℝ) => D.tubeFlow t.val x) := by
    funext t
    change Q.tubeCoordinates.symm (Q.linearFlow t.val (Q.tubeCoordinates x))=_
    rw [← Q.tube_equivariance,Homeomorph.symm_apply_apply]
  rw [he] at hd
  exact hd

end ABCFlow.RotationRoofData

