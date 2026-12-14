/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RotationRoofHomeomorph

/-! The target linear flow uses the constant actual mean in physical time.
The within-strip identity retains that time, including negative increments. -/
set_option autoImplicit false
noncomputable section
open Set
namespace ABCFlow.RotationRoofData
variable {D : CompactReturnData Circle} {ω : ℝ} (Q : RotationRoofData D ω)

def linearFlow : Flow ℝ (Circle × AddCircle (1 : ℝ)) where
  toFun := fun t p => (p.1*Circle.exp (ω*(t/Q.mean)),p.2+(t/Q.mean : ℝ))
  map_add' := by
    intro s t p
    apply Prod.ext
    · change p.1*Circle.exp (ω*((s+t)/Q.mean))=
        (p.1*Circle.exp (ω*(t/Q.mean)))*Circle.exp (ω*(s/Q.mean))
      rw [mul_assoc,← Circle.exp_add]
      congr 2
      ring
    · change p.2+((s+t)/Q.mean : ℝ)=(p.2+(t/Q.mean : ℝ))+(s/Q.mean : ℝ)
      rw [add_div,AddCircle.coe_add]
      abel
  map_zero' := by
    intro p
    simp only [zero_div,mul_zero,Circle.exp_zero,mul_one,AddCircle.coe_zero,add_zero,Prod.mk.eta]
  cont' :=
    ((continuous_fst.comp continuous_snd).mul
      (Circle.exp.continuous.comp ((continuous_fst.div_const Q.mean).const_mul ω))).prodMk
      ((continuous_snd.comp continuous_snd).add
        ((AddCircle.continuous_mk' (1 : ℝ)).comp (continuous_fst.div_const Q.mean)))

theorem linearFlow_apply (t : ℝ) (p : Circle × AddCircle (1 : ℝ)) :
    Q.linearFlow t p=(p.1*Circle.exp (ω*(t/Q.mean)),p.2+(t/Q.mean : ℝ)) := rfl

theorem coordinates_time_shift (p : D.closedStrip) (t : ℝ)
    (ht : p.val.2+t ∈ Icc 0 (D.roof p.val.1)) :
    Q.coordinates (⟨(p.val.1,p.val.2+t),ht⟩ : D.closedStrip)=
      Q.linearFlow t (Q.coordinates p) := by
  have hh : Q.height (⟨(p.val.1,p.val.2+t),ht⟩ : D.closedStrip)=Q.height p+t/Q.mean := by
    dsimp [height]
    ring
  apply Prod.ext
  · change p.val.1*Circle.exp (ω*Q.height (⟨(p.val.1,p.val.2+t),ht⟩ : D.closedStrip))=
      (p.val.1*Circle.exp (ω*Q.height p))*Circle.exp (ω*(t/Q.mean))
    rw [hh,mul_add,Circle.exp_add,mul_assoc]
  · change (Q.height (⟨(p.val.1,p.val.2+t),ht⟩ : D.closedStrip) : AddCircle (1 : ℝ))=
      (Q.height p : AddCircle (1 : ℝ))+(t/Q.mean : ℝ)
    rw [hh,AddCircle.coe_add]

theorem suspension_equivariance_within (p : D.closedStrip) (t : ℝ)
    (ht : p.val.2+t ∈ Icc 0 (D.roof p.val.1)) :
    Q.suspensionHomeomorph (D.suspensionFlow t (Quotient.mk _ p))=
      Q.linearFlow t (Q.suspensionHomeomorph (Quotient.mk _ p)) := by
  rw [D.suspensionFlow_within p t ht,Q.suspensionHomeomorph_mk,Q.suspensionHomeomorph_mk]
  exact Q.coordinates_time_shift p t ht

end ABCFlow.RotationRoofData

