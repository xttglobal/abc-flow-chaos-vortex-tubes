/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ScalarPositionGeometry

/-! A closed face with first source parameter zero has only one active
source direction. Removing the unused polynomial columns preserves its
exact point and the same scalar remainder witness. -/
set_option autoImplicit false
namespace ABCFlow.ScalarPositionStep

def freezeFirst (D : QuadraticDoubleton) : QuadraticDoubleton :=
  { D with linearFrame := ![0,D.linearFrame 1]
           quadraticFrame := ![0,0,D.quadraticFrame 2] }

theorem freezeFirst_point (D : QuadraticDoubleton) {ξ : Fin 2 → ℝ}
    (hξ : ξ 0 = 0) (η : Fin 3 → ℝ) :
    (freezeFirst D).point ξ η = D.point ξ η := by
  ext i
  simp [QuadraticDoubleton.point,freezeFirst,affineCombination,
    QuadraticDoubleton.monomials,rationalVector,Fin.sum_univ_succ,hξ]

theorem carries_freezeFirst {D : QuadraticDoubleton} {r : RationalVector}
    {I : RationalInterval} {ξ : Fin 2 → ℝ} {x : Space}
    (hξ : ξ 0 = 0) (h : Carries D r I ξ x) : Carries (freezeFirst D) r I ξ x := by
  obtain ⟨hP,η,hη,hx,hr⟩ := h
  exact ⟨hP,η,hη,hx.trans (freezeFirst_point D hξ η).symm,hr⟩

end ABCFlow.ScalarPositionStep
