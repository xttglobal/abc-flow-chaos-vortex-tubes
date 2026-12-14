/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuadraticTangentModel
import ABCFlow.DoubletonSubdivision

/-!
Evaluate a retained quadratic source model at an exact parameter point or
on a smaller parameter box. Rational rows are applied before interval
boxing, retaining cancellation in target-chart coordinates.
-/

set_option autoImplicit false

namespace ABCFlow.QuadraticDoubleton

def rationalMonomials (ξ : Fin 2 → ℚ) : Fin 3 → ℚ := ![ξ 0 ^ 2, ξ 0 * ξ 1, ξ 1 ^ 2]

theorem rationalMonomials_cast (ξ : Fin 2 → ℚ) :
    (fun j => (rationalMonomials ξ j : ℝ)) = monomials (fun j => (ξ j : ℝ)) := by
  ext j
  fin_cases j <;> simp [rationalMonomials, monomials]

def parameterPoint (D : QuadraticDoubleton) (ξ : Fin 2 → ℚ) : RationalVector :=
  D.center + rationalCombination D.linearFrame ξ +
    rationalCombination D.quadraticFrame (rationalMonomials ξ)

theorem point_at_rational (D : QuadraticDoubleton) (ξ : Fin 2 → ℚ) (η : Fin 3 → ℝ) :
    D.point (fun j => (ξ j : ℝ)) η =
      rationalVector (D.parameterPoint ξ) + affineCombination D.remainderFrame η := by
  simp only [point, parameterPoint, rationalVector_add, rationalCombination_cast, rationalMonomials_cast]

def rowValue (row v : RationalVector) : ℚ := ∑ i, row i * v i

theorem rowValue_cast (row v : RationalVector) :
    (rowValue row v : ℝ) = rationalRow row (rationalVector v) := by
  simp [rowValue, rationalRow_apply, rationalVector]

def frameRowBox {m : ℕ} (row : RationalVector) (A : Fin m → RationalVector)
    (P : Fin m → RationalInterval) : RationalInterval :=
  RationalInterval.sum Finset.univ fun j => (P j).mul (RationalInterval.point (rowValue row (A j)))

theorem frameRowBox_mem {m : ℕ} (row : RationalVector) (A : Fin m → RationalVector)
    {P : Fin m → RationalInterval} {ξ : Fin m → ℝ} (hξ : ∀ j, ξ j ∈ P j) :
    rationalRow row (affineCombination A ξ) ∈ frameRowBox row A P := by
  have hh := RationalInterval.sum_mem Finset.univ _
    (fun j => ξ j * (rowValue row (A j) : ℝ))
    (fun j _ => RationalInterval.mul_mem (hξ j) (RationalInterval.mem_point _))
  simpa only [frameRowBox, affineCombination, map_sum, map_smul, smul_eq_mul,
    rowValue_cast] using hh

def pointRowBox (D : QuadraticDoubleton) (ξ : Fin 2 → ℚ) (row : RationalVector) : RationalInterval :=
  (RationalInterval.point (rowValue row (D.parameterPoint ξ))).add
    (frameRowBox row D.remainderFrame D.remainderBox)

theorem pointRowBox_mem {D : QuadraticDoubleton} {ξ : Fin 2 → ℚ} {y : Space}
    (hy : D.MemAt (fun j => (ξ j : ℝ)) y) (row : RationalVector) :
    rationalRow row y ∈ D.pointRowBox ξ row := by
  obtain ⟨_, η, hη, rfl⟩ := hy
  rw [D.point_at_rational, map_add]
  have hh := RationalInterval.add_mem (RationalInterval.mem_point (rowValue row (D.parameterPoint ξ)))
    (frameRowBox_mem row D.remainderFrame hη)
  simpa only [pointRowBox, rowValue_cast] using hh

def pointBox (D : QuadraticDoubleton) (ξ : Fin 2 → ℚ) : JetChecker.Box :=
  fun i => D.pointRowBox ξ (fun j => if j = i then 1 else 0)

theorem pointBox_mem {D : QuadraticDoubleton} {ξ : Fin 2 → ℚ} {y : Space}
    (hy : D.MemAt (fun j => (ξ j : ℝ)) y) (i : Fin 3) : y i ∈ D.pointBox ξ i := by
  have hh := pointRowBox_mem hy (fun j => if j = i then 1 else 0)
  simpa [pointBox, rationalRow_apply, apply_ite] using hh

def directionRowBox (D : QuadraticDoubleton) (E : Fin 2 → JetChecker.Box)
    (P : Fin 2 → RationalInterval) (j : Fin 2) (row : RationalVector) : RationalInterval :=
  ((RationalInterval.point (rowValue row (D.linearFrame j))).add
    (frameRowBox row D.quadraticFrame (monomialDirectionBox P j))).add
    (frameRowBox row D.remainderFrame (E j))

theorem directionRowBox_mem {D : QuadraticDoubleton} {E : Fin 2 → JetChecker.Box}
    {P : Fin 2 → RationalInterval} {ξ : Fin 2 → ℝ} (hξ : ∀ j, ξ j ∈ P j)
    {j : Fin 2} {u : Space} (hu : D.TangentMem E ξ j u) (row : RationalVector) :
    rationalRow row u ∈ D.directionRowBox E P j row := by
  obtain ⟨ζ, hζ, rfl⟩ := hu
  have hh := RationalInterval.add_mem
    (RationalInterval.add_mem (RationalInterval.mem_point (rowValue row (D.linearFrame j)))
      (frameRowBox_mem row D.quadraticFrame (monomialDirection_mem hξ j)))
    (frameRowBox_mem row D.remainderFrame hζ)
  simpa only [directionRowBox, nominalDirection, map_add, rowValue_cast] using hh

end ABCFlow.QuadraticDoubleton
