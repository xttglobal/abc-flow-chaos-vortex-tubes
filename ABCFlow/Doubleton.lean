/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.FrameRecenter

/-!
# Affine sets with persistent parameters and a remainder frame

Membership records the same parameter vector through every transport step.
Only the coordinates in the three-dimensional remainder frame may change.
-/

set_option autoImplicit false

namespace ABCFlow

theorem affineCombination_join {m n : ℕ} (A : Fin m → RationalVector) (B : Fin n → RationalVector)
    (ξ : Fin m → ℝ) (η : Fin n → ℝ) :
    affineCombination (Fin.addCases A B) (Fin.addCases ξ η) =
      affineCombination A ξ + affineCombination B η := by
  unfold affineCombination
  rw [Fin.sum_univ_add]
  simp

theorem affineCombination_zero {m : ℕ} (ξ : Fin m → ℝ) :
    affineCombination (fun _ => (0 : RationalVector)) ξ = 0 := by
  have hz : rationalVector (0 : RationalVector) = (0 : Space) := by
    funext i
    exact Rat.cast_zero
  simp only [affineCombination, hz, smul_zero, Finset.sum_const_zero]

structure Doubleton (m : ℕ) where
  center : RationalVector
  frame : Fin m → RationalVector
  parameters : Fin m → RationalInterval
  remainderFrame : Fin 3 → RationalVector
  remainderBox : JetChecker.Box
  deriving DecidableEq

namespace Doubleton

def point {m : ℕ} (D : Doubleton m) (ξ : Fin m → ℝ) (η : Fin 3 → ℝ) : Space :=
  rationalVector D.center + affineCombination D.frame ξ + affineCombination D.remainderFrame η

def MemAt {m : ℕ} (D : Doubleton m) (ξ : Fin m → ℝ) (y : Space) : Prop :=
  (∀ j, ξ j ∈ D.parameters j) ∧
    ∃ η : Fin 3 → ℝ, (∀ i, η i ∈ D.remainderBox i) ∧ y = D.point ξ η

def carrier {m : ℕ} (D : Doubleton m) : Set Space := {y | ∃ ξ, D.MemAt ξ y}

theorem memAt_point {m : ℕ} (D : Doubleton m) (ξ : Fin m → ℝ) (η : Fin 3 → ℝ)
    (hξ : ∀ j, ξ j ∈ D.parameters j) (hη : ∀ i, η i ∈ D.remainderBox i) : D.MemAt ξ (D.point ξ η) :=
  ⟨hξ, η, hη, rfl⟩

end Doubleton
end ABCFlow
