/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.NormalFormDenominators
import ABCFlow.RationalComplexBox

/-!
Finite enclosure of the quadratic homological quotients and the displayed
resonant-coefficient expression. Input coefficients must already belong to
their boxes. Identification with derivatives in an oriented normalized
eigenbasis, and with a symplectic normal form, are separate obligations.
-/

namespace ABCFlow.NormalForm

open RationalComplexBox

def realPoint (q : ℚ) : RationalComplexBox :=
  ⟨RationalInterval.point q, RationalInterval.point 0⟩

theorem realPoint_mem (q : ℚ) : ((q : ℝ) : ℂ) ∈ realPoint q := by
  change (q : ℝ) ∈ RationalInterval.point q ∧ (0 : ℝ) ∈ RationalInterval.point 0
  exact ⟨RationalInterval.mem_point q, by simpa using RationalInterval.mem_point 0⟩

def quadraticDenominatorBox (Z : RationalComplexBox) : Fin 5 → RationalComplexBox :=
  ![(Z.mul Z).add Z.neg, (realPoint 1).add Z.neg,
    (Z.conj.mul Z.conj).add Z.neg, (realPoint 1).add Z.conj.neg,
    (Z.mul Z).add Z.conj.neg]

theorem quadraticDenominatorBox_mem {Z : RationalComplexBox} {z : ℂ} (hz : z ∈ Z)
    (j : Fin 5) : denominator z ⟨j.val, by omega⟩ ∈ quadraticDenominatorBox Z j := by
  have hone : (1 : ℂ) ∈ realPoint 1 := by simpa using realPoint_mem 1
  fin_cases j
  · change z^2-z ∈ (Z.mul Z).add Z.neg
    simpa only [pow_two, sub_eq_add_neg] using add_mem (mul_mem hz hz) (neg_mem hz)
  · exact add_mem hone (neg_mem hz)
  · change (star z)^2-z ∈ (Z.conj.mul Z.conj).add Z.neg
    simpa only [pow_two, sub_eq_add_neg] using
      add_mem (mul_mem (conj_mem hz) (conj_mem hz)) (neg_mem hz)
  · exact add_mem hone (neg_mem (conj_mem hz))
  · change z^2-star z ∈ (Z.mul Z).add Z.conj.neg
    simpa only [pow_two, sub_eq_add_neg] using
      add_mem (mul_mem hz hz) (neg_mem (conj_mem hz))

/-- Input order: c20, c11, c02, d21. -/
def numerator (C : Fin 4 → ℂ) : Fin 5 → ℂ := ![C 0,C 1,C 2,star (C 1),star (C 2)]
def numeratorBox (C : Fin 4 → RationalComplexBox) : Fin 5 → RationalComplexBox :=
  ![C 0,C 1,C 2,(C 1).conj,(C 2).conj]

theorem numeratorBox_mem {C : Fin 4 → ℂ} {B : Fin 4 → RationalComplexBox}
    (hC : ∀ j, C j ∈ B j) (j : Fin 5) : numerator C j ∈ numeratorBox B j := by
  fin_cases j
  · exact hC 0
  · exact hC 1
  · exact hC 2
  · exact conj_mem (hC 1)
  · exact conj_mem (hC 2)

noncomputable def quadraticQuotient (z : ℂ) (C : Fin 4 → ℂ) (j : Fin 5) : ℂ :=
  numerator C j / denominator z ⟨j.val, by omega⟩

def quadraticQuotientBox (Z : RationalComplexBox) (C : Fin 4 → RationalComplexBox)
    (r : Fin 4 → ℚ) (j : Fin 5) : RationalComplexBox :=
  (numeratorBox C j).div (quadraticDenominatorBox Z j)
    (r (gapIndex ⟨j.val, by omega⟩))

theorem quadraticQuotientBox_mem {T : RationalInterval} {r : Fin 4 → ℚ}
    (h : EllipticSpectralGaps.Valid T r)
    (M : Matrix (Fin 2) (Fin 2) ℝ) (hd : M.det=1) (ht : M.trace ∈ T)
    (z : ℂ) (he : Module.End.HasEigenvalue ((M.map Complex.ofReal).toLin') z)
    {Z : RationalComplexBox} (hz : z ∈ Z)
    {C : Fin 4 → ℂ} {B : Fin 4 → RationalComplexBox} (hC : ∀ j, C j ∈ B j)
    (j : Fin 5) : quadraticQuotient z C j ∈ quadraticQuotientBox Z B r j := by
  exact div_mem (numeratorBox_mem hC j) (quadraticDenominatorBox_mem hz j)
    (h.2.2 (gapIndex ⟨j.val, by omega⟩)).1
    (matrix_denominator_lower h M hd ht z he ⟨j.val, by omega⟩)

noncomputable def resonantExpression (z : ℂ) (C : Fin 4 → ℂ) : ℂ :=
  let p := quadraticQuotient z C
  C 3 + (2 : ℝ) • (C 0 * p 1) + C 1 * p 0 + C 1 * p 3 +
    (2 : ℝ) • (C 2 * p 4)

def resonantExpressionBox (Z : RationalComplexBox) (B : Fin 4 → RationalComplexBox)
    (r : Fin 4 → ℚ) : RationalComplexBox :=
  let p := quadraticQuotientBox Z B r
  ((((B 3).add (((B 0).mul (p 1)).realScale (RationalInterval.point 2))).add
    ((B 1).mul (p 0))).add ((B 1).mul (p 3))).add
    (((B 2).mul (p 4)).realScale (RationalInterval.point 2))

theorem resonantExpressionBox_mem {T : RationalInterval} {r : Fin 4 → ℚ}
    (h : EllipticSpectralGaps.Valid T r)
    (M : Matrix (Fin 2) (Fin 2) ℝ) (hd : M.det=1) (ht : M.trace ∈ T)
    (z : ℂ) (he : Module.End.HasEigenvalue ((M.map Complex.ofReal).toLin') z)
    {Z : RationalComplexBox} (hz : z ∈ Z)
    {C : Fin 4 → ℂ} {B : Fin 4 → RationalComplexBox} (hC : ∀ j, C j ∈ B j) :
    resonantExpression z C ∈ resonantExpressionBox Z B r := by
  have hp := quadraticQuotientBox_mem h M hd ht z he hz hC
  have htwo : (2 : ℝ) ∈ RationalInterval.point 2 := by
    simpa using RationalInterval.mem_point 2
  exact add_mem (add_mem (add_mem (add_mem (hC 3)
    (realScale_mem (mul_mem (hC 0) (hp 1)) htwo))
    (mul_mem (hC 1) (hp 0))) (mul_mem (hC 1) (hp 3)))
    (realScale_mem (mul_mem (hC 2) (hp 4)) htwo)

noncomputable def twistExpression (z : ℂ) (C : Fin 4 → ℂ) : ℝ := (star z * resonantExpression z C).im
def twistExpressionBox (Z : RationalComplexBox) (B : Fin 4 → RationalComplexBox)
    (r : Fin 4 → ℚ) : RationalInterval := (Z.conj.mul (resonantExpressionBox Z B r)).im

theorem twistExpressionBox_mem {T : RationalInterval} {r : Fin 4 → ℚ}
    (h : EllipticSpectralGaps.Valid T r)
    (M : Matrix (Fin 2) (Fin 2) ℝ) (hd : M.det=1) (ht : M.trace ∈ T)
    (z : ℂ) (he : Module.End.HasEigenvalue ((M.map Complex.ofReal).toLin') z)
    {Z : RationalComplexBox} (hz : z ∈ Z)
    {C : Fin 4 → ℂ} {B : Fin 4 → RationalComplexBox} (hC : ∀ j, C j ∈ B j) :
    twistExpression z C ∈ twistExpressionBox Z B r :=
  (mul_mem (conj_mem hz) (resonantExpressionBox_mem h M hd ht z he hz hC)).2

end ABCFlow.NormalForm

