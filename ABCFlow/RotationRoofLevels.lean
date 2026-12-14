/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RotationStripCoordinates

/-! Algebraic integer levels for an actual positive return roof which is
cohomologous to a positive constant. Closed-strip coincidences are precisely
the original seam identifications; no shifted first-return packet is assumed. -/
set_option autoImplicit false
noncomputable section
open Set
namespace ABCFlow

structure RotationRoofData (D : CompactReturnData Circle) (ω : ℝ) where
  mean : ℝ
  mean_pos : 0 < mean
  transfer : Circle → ℝ
  transfer_continuous : Continuous transfer
  base_rotation : ∀ w, D.baseMap w=w*Circle.exp ω
  roof_eq : ∀ w, D.roof w=mean+transfer (w*Circle.exp ω)-transfer w

namespace RotationRoofData
variable {D : CompactReturnData Circle} {ω : ℝ} (Q : RotationRoofData D ω)

def rotate (_Q : RotationRoofData D ω) (n : ℤ) (w : Circle) : Circle :=
  w*Circle.exp ((n : ℝ)*ω)

theorem rotate_zero (w : Circle) : Q.rotate 0 w=w := by simp [rotate]

theorem rotate_succ (n : ℤ) (w : Circle) :
    Q.rotate (n+1) w=Q.rotate n w*Circle.exp ω := by
  simp only [rotate,Int.cast_add,Int.cast_one,add_mul,one_mul,Circle.exp_add,mul_assoc]

theorem rotate_one (w : Circle) : Q.rotate 1 w=D.baseMap w := by
  simp only [rotate,Int.cast_one,one_mul,Q.base_rotation]

def level (w : Circle) (n : ℤ) : ℝ :=
  (n : ℝ)*Q.mean+Q.transfer (Q.rotate n w)-Q.transfer w

theorem level_zero (w : Circle) : Q.level w 0=0 := by simp [level,Q.rotate_zero]

theorem level_one (w : Circle) : Q.level w 1=D.roof w := by
  simpa only [level,rotate,Int.cast_one,one_mul] using (Q.roof_eq w).symm

theorem level_succ (w : Circle) (n : ℤ) :
    Q.level w (n+1)=Q.level w n+D.roof (Q.rotate n w) := by
  rw [Q.roof_eq]
  simp only [level,Int.cast_add,Int.cast_one,Q.rotate_succ]
  ring

theorem level_strictMono (w : Circle) : StrictMono (Q.level w) := by
  apply strictMono_int_of_lt_succ
  intro n
  rw [Q.level_succ]
  exact lt_add_of_pos_right _ (D.roof_pos _)

theorem level_strip_cases (p q : D.closedStrip) (n : ℤ)
    (hb : q.val.1=Q.rotate n p.val.1)
    (ht : p.val.2=q.val.2+Q.level p.val.1 n) : D.seamRel p q := by
  have hu : n ≤ 1 := (Q.level_strictMono p.val.1).le_iff_le.mp (by
    rw [Q.level_one]
    linarith [p.property.2,q.property.1])
  have hl : 0 ≤ n+1 := (Q.level_strictMono p.val.1).le_iff_le.mp (by
    rw [Q.level_zero,Q.level_succ,← hb]
    linarith [p.property.1,q.property.2])
  have hn : n=-1 ∨ n=0 ∨ n=1 := by omega
  rcases hn with rfl | rfl | rfl
  · have hb' : p.val.1=D.baseMap q.val.1 := by
      have hh := Q.rotate_succ (-1) p.val.1
      norm_num only [neg_add_cancel,Q.rotate_zero] at hh
      rw [← hb,← Q.base_rotation] at hh
      exact hh
    have hlv : Q.level p.val.1 (-1)=-D.roof q.val.1 := by
      have hh := Q.level_succ p.val.1 (-1)
      norm_num only [neg_add_cancel,Q.level_zero] at hh
      rw [← hb] at hh
      linarith
    rw [hlv] at ht
    exact Or.inr (Or.inl ⟨by linarith [p.property.1,q.property.2],
      by linarith [p.property.1,q.property.2],hb'⟩)
  · rw [Q.rotate_zero] at hb
    rw [Q.level_zero,add_zero] at ht
    exact Or.inl (Subtype.ext (Prod.ext hb.symm ht))
  · rw [Q.rotate_one] at hb
    rw [Q.level_one] at ht
    exact Or.inr (Or.inr ⟨by linarith [p.property.2,q.property.1],
      by linarith [p.property.2,q.property.1],hb.symm⟩)

end RotationRoofData
end ABCFlow

