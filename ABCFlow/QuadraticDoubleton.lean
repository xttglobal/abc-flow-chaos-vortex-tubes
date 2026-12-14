/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Doubleton

/-!
# Moving-frame sets with exact quadratic source parameters

The three quadratic monomials are functions of the same two persistent
source parameters. They are never independent choices in membership.
The underlying affine hull is available for conservative interval bounds.
-/

set_option autoImplicit false

namespace ABCFlow

namespace RationalInterval

/-- A nonnegative square enclosure. For intervals straddling zero it is
the exact interval hull, unlike multiplication of two independent copies. -/
def nonnegativeSquare (I : RationalInterval) : RationalInterval :=
  ⟨0, TrigInterval.magnitude I ^ 2⟩

theorem nonnegativeSquare_mem {I : RationalInterval} {x : ℝ} (hx : x ∈ I) :
    x ^ 2 ∈ I.nonnegativeSquare := by
  constructor
  · simpa only [nonnegativeSquare, Rat.cast_zero] using sq_nonneg x
  · change x ^ 2 ≤ ((TrigInterval.magnitude I ^ 2 : ℚ) : ℝ)
    push_cast
    simpa only [sq_abs] using pow_le_pow_left₀ (abs_nonneg x) (TrigInterval.abs_le_magnitude hx) 2

end RationalInterval

structure QuadraticDoubleton where
  center : RationalVector
  linearFrame : Fin 2 → RationalVector
  quadraticFrame : Fin 3 → RationalVector
  parameters : Fin 2 → RationalInterval
  remainderFrame : Fin 3 → RationalVector
  remainderBox : JetChecker.Box
  deriving DecidableEq

namespace QuadraticDoubleton

def monomials (ξ : Fin 2 → ℝ) : Fin 3 → ℝ := ![ξ 0 ^ 2, ξ 0 * ξ 1, ξ 1 ^ 2]

def monomialBox (P : Fin 2 → RationalInterval) : Fin 3 → RationalInterval :=
  ![(P 0).nonnegativeSquare, (P 0).mul (P 1), (P 1).nonnegativeSquare]

def expandedParameters (ξ : Fin 2 → ℝ) : Fin 5 → ℝ :=
  fun j => Fin.addCases (m := 2) (n := 3) ξ (monomials ξ) j

def affineHull (D : QuadraticDoubleton) : Doubleton 5 where
  center := D.center
  frame j := Fin.addCases (m := 2) (n := 3) D.linearFrame D.quadraticFrame j
  parameters j := Fin.addCases (m := 2) (n := 3) D.parameters (monomialBox D.parameters) j
  remainderFrame := D.remainderFrame
  remainderBox := D.remainderBox

def point (D : QuadraticDoubleton) (ξ : Fin 2 → ℝ) (η : Fin 3 → ℝ) : Space :=
  rationalVector D.center + affineCombination D.linearFrame ξ +
    affineCombination D.quadraticFrame (monomials ξ) + affineCombination D.remainderFrame η

def MemAt (D : QuadraticDoubleton) (ξ : Fin 2 → ℝ) (y : Space) : Prop :=
  (∀ j, ξ j ∈ D.parameters j) ∧
    ∃ η : Fin 3 → ℝ, (∀ i, η i ∈ D.remainderBox i) ∧ y = D.point ξ η

theorem monomials_mem {P : Fin 2 → RationalInterval} {ξ : Fin 2 → ℝ}
    (hξ : ∀ j, ξ j ∈ P j) : ∀ j, monomials ξ j ∈ monomialBox P j := by
  intro j
  fin_cases j
  · exact RationalInterval.nonnegativeSquare_mem (hξ 0)
  · exact RationalInterval.mul_mem (hξ 0) (hξ 1)
  · exact RationalInterval.nonnegativeSquare_mem (hξ 1)

theorem expandedParameters_mem (D : QuadraticDoubleton) {ξ : Fin 2 → ℝ}
    (hξ : ∀ j, ξ j ∈ D.parameters j) :
    ∀ j, expandedParameters ξ j ∈ D.affineHull.parameters j := by
  intro j
  refine Fin.addCases (m := 2) (n := 3) (fun k => ?_) (fun k => ?_) j
  · simpa only [expandedParameters, affineHull, Fin.addCases_left] using hξ k
  · simpa only [expandedParameters, affineHull, Fin.addCases_right] using monomials_mem hξ k

theorem affineHull_point (D : QuadraticDoubleton) (ξ : Fin 2 → ℝ) (η : Fin 3 → ℝ) :
    D.affineHull.point (expandedParameters ξ) η = D.point ξ η := by
  change rationalVector D.center +
    affineCombination (Fin.addCases D.linearFrame D.quadraticFrame) (Fin.addCases ξ (monomials ξ)) +
    affineCombination D.remainderFrame η = _
  rw [affineCombination_join]
  unfold point
  abel

theorem memAt_iff_affineHull (D : QuadraticDoubleton) (ξ : Fin 2 → ℝ) (y : Space) :
    D.MemAt ξ y ↔ D.affineHull.MemAt (expandedParameters ξ) y := by
  constructor
  · rintro ⟨hξ, η, hη, he⟩
    exact ⟨D.expandedParameters_mem hξ, η, hη, he.trans (D.affineHull_point ξ η).symm⟩
  · rintro ⟨hξ, η, hη, he⟩
    refine ⟨fun j => ?_, η, hη, he.trans (D.affineHull_point ξ η)⟩
    simpa only [expandedParameters, affineHull, Fin.addCases_left] using hξ (j.castAdd 3)

def ofDoubleton (D : Doubleton 2) : QuadraticDoubleton where
  center := D.center
  linearFrame := D.frame
  quadraticFrame := fun _ => 0
  parameters := D.parameters
  remainderFrame := D.remainderFrame
  remainderBox := D.remainderBox

theorem ofDoubleton_point (D : Doubleton 2) (ξ : Fin 2 → ℝ) (η : Fin 3 → ℝ) :
    (ofDoubleton D).point ξ η = D.point ξ η := by
  simp only [point, ofDoubleton, affineCombination_zero, add_zero, Doubleton.point]

theorem ofDoubleton_memAt (D : Doubleton 2) (ξ : Fin 2 → ℝ) (y : Space) :
    (ofDoubleton D).MemAt ξ y ↔ D.MemAt ξ y := by
  unfold MemAt Doubleton.MemAt
  simp_rw [ofDoubleton_point]
  rfl

end QuadraticDoubleton
end ABCFlow
