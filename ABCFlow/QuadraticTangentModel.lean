/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuadraticStep
import ABCFlow.QuadraticDerivativeError

/-! # Source-dependent tangents for quadratic moving-frame sets

Position and tangent remainder coordinates are independent. Tangent
membership records actual directions relative to the retained source
polynomial, and is never obtained by differentiating an existential
position-membership assertion.
-/

set_option autoImplicit false

namespace ABCFlow.QuadraticDoubleton

def monomialDirection (ξ : Fin 2 → ℝ) (j : Fin 2) : Fin 3 → ℝ :=
  if j = 0 then ![2 * ξ 0, ξ 1, 0] else ![0, ξ 0, 2 * ξ 1]

def monomialDirectionBox (P : Fin 2 → RationalInterval) (j : Fin 2) : Fin 3 → RationalInterval :=
  if j = 0 then ![(RationalInterval.point 2).mul (P 0), P 1, RationalInterval.point 0]
  else ![RationalInterval.point 0, P 0, (RationalInterval.point 2).mul (P 1)]

theorem monomialDirection_mem {P : Fin 2 → RationalInterval} {ξ : Fin 2 → ℝ}
    (hξ : ∀ j, ξ j ∈ P j) (j : Fin 2) :
    ∀ k, monomialDirection ξ j k ∈ monomialDirectionBox P j k := by
  intro k
  fin_cases j <;> fin_cases k <;> norm_num [monomialDirection, monomialDirectionBox]
  · simpa only [Rat.cast_ofNat] using RationalInterval.mul_mem (RationalInterval.mem_point 2) (hξ 0)
  · exact hξ 1
  · simpa only [Rat.cast_zero] using RationalInterval.mem_point 0
  · simpa only [Rat.cast_zero] using RationalInterval.mem_point 0
  · exact hξ 0
  · simpa only [Rat.cast_ofNat] using RationalInterval.mul_mem (RationalInterval.mem_point 2) (hξ 1)

def nominalDirection (D : QuadraticDoubleton) (ξ : Fin 2 → ℝ) (j : Fin 2) : Space :=
  rationalVector (D.linearFrame j) + affineCombination D.quadraticFrame (monomialDirection ξ j)

def TangentMem (D : QuadraticDoubleton) (E : Fin 2 → JetChecker.Box)
    (ξ : Fin 2 → ℝ) (j : Fin 2) (u : Space) : Prop :=
  ∃ ζ : Fin 3 → ℝ, (∀ i, ζ i ∈ E j i) ∧
    u = D.nominalDirection ξ j + affineCombination D.remainderFrame ζ

theorem ofDoubleton_nominalDirection (D : Doubleton 2) (ξ : Fin 2 → ℝ) (j : Fin 2) :
    (ofDoubleton D).nominalDirection ξ j = rationalVector (D.frame j) := by
  simp only [nominalDirection, ofDoubleton, affineCombination_zero, add_zero]

def totalOffsetBox (D : QuadraticDoubleton) : JetChecker.Box :=
  fun i => (D.linearOffsetBox i).add (D.nonlinearOffsetBox i)

def tangentOffsetBox (D : QuadraticDoubleton) (E : Fin 2 → JetChecker.Box) (j : Fin 2) : JetChecker.Box :=
  fun i => (RationalInterval.sum Finset.univ fun k =>
    (monomialDirectionBox D.parameters j k).mul (RationalInterval.point (D.quadraticFrame k i))).add
    (RationalInterval.sum Finset.univ fun k =>
      (E j k).mul (RationalInterval.point (D.remainderFrame k i)))

def directionBox (D : QuadraticDoubleton) (E : Fin 2 → JetChecker.Box) (j : Fin 2) : JetChecker.Box :=
  fun i => (RationalInterval.point (D.linearFrame j i)).add (D.tangentOffsetBox E j i)

theorem tangentOffset_mem (D : QuadraticDoubleton) {E : Fin 2 → JetChecker.Box}
    {ξ : Fin 2 → ℝ} {ζ : Fin 3 → ℝ} (hξ : ∀ k, ξ k ∈ D.parameters k) {j : Fin 2}
    (hζ : ∀ k, ζ k ∈ E j k) :
    ∀ i, (affineCombination D.quadraticFrame (monomialDirection ξ j) +
      affineCombination D.remainderFrame ζ) i ∈ D.tangentOffsetBox E j i := by
  intro i
  have hq := RationalInterval.sum_mem Finset.univ _
    (fun k => monomialDirection ξ j k * (D.quadraticFrame k i : ℝ))
    (fun k _ => RationalInterval.mul_mem (monomialDirection_mem hξ j k) (RationalInterval.mem_point _))
  have hr := RationalInterval.sum_mem Finset.univ _
    (fun k => ζ k * (D.remainderFrame k i : ℝ))
    (fun k _ => RationalInterval.mul_mem (hζ k) (RationalInterval.mem_point _))
  simpa only [tangentOffsetBox, affineCombination, Finset.sum_apply, Pi.smul_apply, smul_eq_mul,
    rationalVector, Pi.add_apply] using RationalInterval.add_mem hq hr

theorem hessian_direction_expansion (t : ℝ) (x : Space) (A : Fin 2 → RationalVector)
    (ξ : Fin 2 → ℝ) (j : Fin 2) :
    (∑ k, monomialDirection ξ j k • hessianColumns t x A k) =
      flowHessian t x (affineCombination A ξ) (rationalVector (A j)) := by
  have hs := flowHessian_symmetric t x (rationalVector (A 1)) (rationalVector (A 0))
  fin_cases j <;> ext i
  all_goals
    have hs' := congrFun hs i
    simp only [flowHessian] at hs'
    norm_num [monomialDirection, hessianColumns, affineCombination, Fin.sum_univ_succ,
      Fin.sum_univ_zero, add_zero,
      Matrix.cons_val_zero, Matrix.cons_val_succ, Fin.succ_zero_eq_one,
      flowHessian, map_add, map_smul, add_apply, smul_apply, Pi.smul_apply, Pi.add_apply,
      smul_eq_mul, Finset.sum_apply, zero_mul]
    try rw [hs']
    ring

noncomputable def transportedDirection (D : QuadraticDoubleton) (t : ℝ)
    (ξ : Fin 2 → ℝ) (j : Fin 2) (ζ : Fin 3 → ℝ) : Space :=
  let x := rationalVector D.center
  flowDerivative t x (rationalVector (D.linearFrame j)) +
    (∑ k, monomialDirection ξ j k • transportedQuadraticColumns t x D.linearFrame D.quadraticFrame k) +
    flowDerivative t x (affineCombination D.remainderFrame ζ)

theorem transportedDirection_eq (D : QuadraticDoubleton) (t : ℝ)
    (ξ : Fin 2 → ℝ) (j : Fin 2) (ζ : Fin 3 → ℝ) :
    D.transportedDirection t ξ j ζ =
      flowDerivative t (rationalVector D.center)
        (D.nominalDirection ξ j + affineCombination D.remainderFrame ζ) +
      flowHessian t (rationalVector D.center) (affineCombination D.linearFrame ξ)
        (rationalVector (D.linearFrame j)) := by
  simp only [transportedDirection, transportedQuadraticColumns, smul_add, Finset.sum_add_distrib]
  rw [hessian_direction_expansion]
  simp only [nominalDirection, affineCombination, map_add, map_sum, map_smul]
  abel

def tangentPad (D : QuadraticDoubleton) (E : Fin 2 → JetChecker.Box)
    (T : RationalInterval) (j : Fin 2) : ℚ :=
  RationalQuadraticBounds.derivativeSourcePad T D.totalOffsetBox (D.directionBox E j)
    D.nonlinearOffsetBox (fun i => RationalInterval.point (D.linearFrame j i)) (D.tangentOffsetBox E j)

theorem transportedDirection_error_le (D : QuadraticDoubleton) {E : Fin 2 → JetChecker.Box}
    {T : RationalInterval} (hT : TrigInterval.magnitude T < 1 / 2) {t : ℝ} (ht : t ∈ T)
    {ξ : Fin 2 → ℝ} {η ζ : Fin 3 → ℝ} {j : Fin 2}
    (hξ : ∀ k, ξ k ∈ D.parameters k) (hη : ∀ k, η k ∈ D.remainderBox k) (hζ : ∀ k, ζ k ∈ E j k) :
    ‖flowDerivative t (D.point ξ η) (D.nominalDirection ξ j + affineCombination D.remainderFrame ζ) -
      D.transportedDirection t ξ j ζ‖ ≤ (D.tangentPad E T j : ℝ) := by
  let x := rationalVector D.center
  let l := affineCombination D.linearFrame ξ
  let w := affineCombination D.quadraticFrame (monomials ξ) + affineCombination D.remainderFrame η
  let a := rationalVector (D.linearFrame j)
  let b := affineCombination D.quadraticFrame (monomialDirection ξ j) + affineCombination D.remainderFrame ζ
  have hp : D.point ξ η = x + (l + w) := by dsimp only [point, x, l, w]; abel
  have hu : D.nominalDirection ξ j + affineCombination D.remainderFrame ζ = a + b := by
    dsimp only [nominalDirection, a, b]
    abel
  rw [transportedDirection_eq, hp, hu]
  have h := RationalQuadraticBounds.derivative_source_error_le hT ht x l w a b
    (D := D.totalOffsetBox) (U := D.directionBox E j) (W := D.nonlinearOffsetBox)
    (A := fun i => RationalInterval.point (D.linearFrame j i)) (B := D.tangentOffsetBox E j)
    (fun i => RationalInterval.add_mem (D.linearOffset_mem hξ i) (D.nonlinearOffset_mem hξ hη i))
    (fun i => RationalInterval.add_mem (RationalInterval.mem_point _) (D.tangentOffset_mem hξ hζ i))
    (D.nonlinearOffset_mem hξ hη) (fun _ => RationalInterval.mem_point _) (D.tangentOffset_mem hξ hζ)
  simpa only [sub_add_eq_sub_sub] using! h

end ABCFlow.QuadraticDoubleton
