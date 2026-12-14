/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ScalarPositionStep
import ABCFlow.QuadraticSubdivision

/-! Exact source translation and physical-row extraction preserve the same
remainder witness through a scalar position refinement. -/
set_option autoImplicit false
namespace ABCFlow.ScalarPositionStep
open QuadraticDoubleton

def reanchor (D : QuadraticDoubleton) (γ : Fin 2 → ℚ)
    (P : Fin 2 → RationalInterval) : QuadraticDoubleton where
  center := D.parameterPoint γ
  linearFrame := D.shiftedLinear γ
  quadraticFrame := D.quadraticFrame
  parameters := P
  remainderFrame := D.remainderFrame
  remainderBox := D.remainderBox

theorem reanchor_point (D : QuadraticDoubleton) (γ : Fin 2 → ℚ)
    (P : Fin 2 → RationalInterval) (ξ : Fin 2 → ℝ) (η : Fin 3 → ℝ) :
    (reanchor D γ P).point ξ η = D.point (fun j => ξ j + (γ j : ℝ)) η := by
  ext i
  simp [point,reanchor,shiftedLinear,parameterPoint,rationalCombination,
    rationalMonomials,rationalVector,affineCombination,monomials,Fin.sum_univ_succ,Pi.smul_apply]
  ring

theorem carries_reanchor {D : QuadraticDoubleton} {γ : Fin 2 → ℚ}
    {P : Fin 2 → RationalInterval} {r : RationalVector} {I : RationalInterval}
    {ξ : Fin 2 → ℝ} {x : Space} (hξ : ∀ j, ξ j ∈ P j)
    (h : Carries D r I (fun j => ξ j + (γ j : ℝ)) x) :
    Carries (reanchor D γ P) r I ξ x := by
  obtain ⟨_,η,hη,hx,hr⟩ := h
  exact ⟨hξ,η,hη,hx.trans (reanchor_point D γ P ξ η).symm,hr⟩

def polynomialRowBox (D : QuadraticDoubleton) (P : Fin 2 → RationalInterval)
    (a : RationalVector) : RationalInterval :=
  ((RationalInterval.point (rowValue a D.center)).add (frameRowBox a D.linearFrame P)).add
    (frameRowBox a D.quadraticFrame (monomialBox P))

theorem carries_row_mem {D : QuadraticDoubleton} {P : Fin 2 → RationalInterval}
    {r : RationalVector} {I : RationalInterval} {ξ : Fin 2 → ℝ} {x : Space}
    (h : Carries D r I ξ x) (hξ : ∀ j, ξ j ∈ P j) (a : RationalVector)
    (hr : r = fun k => rowValue a (D.remainderFrame k)) :
    rationalRow a x ∈ (polynomialRowBox D P a).add I := by
  obtain ⟨_,η,_,rfl,hη⟩ := h
  have he : rationalRow a (affineCombination D.remainderFrame η) = rationalRow r η := by
    rw [hr]
    simp only [affineCombination,map_sum,map_smul,smul_eq_mul,rationalRow_apply,
      rowValue,Rat.cast_sum,Rat.cast_mul,rationalVector]
    apply Finset.sum_congr rfl
    intro k _
    ring
  simp only [point,map_add,he]
  apply RationalInterval.add_mem _ hη
  apply RationalInterval.add_mem _ (frameRowBox_mem a _ (monomials_mem hξ))
  apply RationalInterval.add_mem _ (frameRowBox_mem a _ hξ)
  simpa only [rowValue_cast] using RationalInterval.mem_point (rowValue a D.center)

end ABCFlow.ScalarPositionStep
