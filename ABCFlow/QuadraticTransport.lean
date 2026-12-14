/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuadraticCoefficients
import ABCFlow.RationalQuadraticBounds

/-! # One-step quadratic source transport with a rational error bound

The predictor below uses the actual centre value, first derivative and
Hessian. Replacing those coefficients with checked rational intervals and
recentring the bounded error remains a separate certificate operation.
-/

set_option autoImplicit false

namespace ABCFlow.QuadraticDoubleton

def linearOffsetBox (D : QuadraticDoubleton) : JetChecker.Box := fun i =>
  RationalInterval.sum Finset.univ fun j =>
    (D.parameters j).mul (RationalInterval.point (D.linearFrame j i))

def nonlinearOffsetBox (D : QuadraticDoubleton) : JetChecker.Box := fun i =>
  (RationalInterval.sum Finset.univ fun j =>
    (monomialBox D.parameters j).mul (RationalInterval.point (D.quadraticFrame j i))).add
  (RationalInterval.sum Finset.univ fun j =>
    (D.remainderBox j).mul (RationalInterval.point (D.remainderFrame j i)))

theorem linearOffset_mem (D : QuadraticDoubleton) {ξ : Fin 2 → ℝ}
    (hξ : ∀ j, ξ j ∈ D.parameters j) :
    ∀ i, affineCombination D.linearFrame ξ i ∈ D.linearOffsetBox i := by
  intro i
  have h := RationalInterval.sum_mem Finset.univ _
    (fun j => ξ j * (D.linearFrame j i : ℝ))
    (fun j _ => RationalInterval.mul_mem (hξ j) (RationalInterval.mem_point _))
  simpa only [linearOffsetBox, affineCombination, Finset.sum_apply, Pi.smul_apply,
    smul_eq_mul, rationalVector] using h

theorem nonlinearOffset_mem (D : QuadraticDoubleton) {ξ : Fin 2 → ℝ} {η : Fin 3 → ℝ}
    (hξ : ∀ j, ξ j ∈ D.parameters j) (hη : ∀ j, η j ∈ D.remainderBox j) :
    ∀ i, (affineCombination D.quadraticFrame (monomials ξ) +
      affineCombination D.remainderFrame η) i ∈ D.nonlinearOffsetBox i := by
  intro i
  have hq := RationalInterval.sum_mem Finset.univ _
    (fun j => monomials ξ j * (D.quadraticFrame j i : ℝ))
    (fun j _ => RationalInterval.mul_mem (monomials_mem hξ j) (RationalInterval.mem_point _))
  have hr := RationalInterval.sum_mem Finset.univ _
    (fun j => η j * (D.remainderFrame j i : ℝ))
    (fun j _ => RationalInterval.mul_mem (hη j) (RationalInterval.mem_point _))
  simpa only [nonlinearOffsetBox, affineCombination, Finset.sum_apply, Pi.smul_apply,
    smul_eq_mul, rationalVector, Pi.add_apply] using RationalInterval.add_mem hq hr

noncomputable def transportedPoint (D : QuadraticDoubleton) (t : ℝ)
    (ξ : Fin 2 → ℝ) (η : Fin 3 → ℝ) : Space :=
  let x := rationalVector D.center
  coverFlow t x + flowDerivative t x (affineCombination D.linearFrame ξ) +
    (∑ j, monomials ξ j • transportedQuadraticColumns t x D.linearFrame D.quadraticFrame j) +
    flowDerivative t x (affineCombination D.remainderFrame η)

theorem transportedPoint_error_identity (D : QuadraticDoubleton) (t : ℝ)
    (ξ : Fin 2 → ℝ) (η : Fin 3 → ℝ) :
    coverFlow t (D.point ξ η) - D.transportedPoint t ξ η =
      let x := rationalVector D.center
      let l := affineCombination D.linearFrame ξ
      let w := affineCombination D.quadraticFrame (monomials ξ) + affineCombination D.remainderFrame η
      coverFlow t (x + (l + w)) - coverFlow t x - flowDerivative t x (l + w) -
        (1 / 2 : ℝ) • flowHessian t x l l := by
  dsimp only [transportedPoint]
  rw [← transported_quadratic_expansion]
  have hp : D.point ξ η = rationalVector D.center +
      (affineCombination D.linearFrame ξ + (affineCombination D.quadraticFrame (monomials ξ) +
        affineCombination D.remainderFrame η)) := by unfold point; abel
  rw [hp]
  simp only [map_add]
  abel

/-- Every point of a quadratic moving-frame set has the stated predictor
error, uniformly over any certified physical-time interval of magnitude
less than `1/2`. The two original source parameters are unchanged. -/
theorem transportedPoint_error_le (D : QuadraticDoubleton)
    {T : RationalInterval} (hT : TrigInterval.magnitude T < 1 / 2) {t : ℝ} (ht : t ∈ T)
    {ξ : Fin 2 → ℝ} {η : Fin 3 → ℝ}
    (hξ : ∀ j, ξ j ∈ D.parameters j) (hη : ∀ j, η j ∈ D.remainderBox j) :
    ‖coverFlow t (D.point ξ η) - D.transportedPoint t ξ η‖ ≤
      (RationalQuadraticBounds.quadraticLinearPad T D.linearOffsetBox D.nonlinearOffsetBox : ℝ) := by
  rw [D.transportedPoint_error_identity]
  exact RationalQuadraticBounds.quadratic_linear_error_le hT ht (rationalVector D.center)
    (D.linearOffset_mem hξ) (D.nonlinearOffset_mem hξ hη)

end ABCFlow.QuadraticDoubleton
