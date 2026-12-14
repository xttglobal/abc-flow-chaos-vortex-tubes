/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuadraticStepData

/-! # Checked actual centre and quadratic predictor coefficients -/

set_option autoImplicit false

namespace ABCFlow.QuadraticStepCertificate

theorem inputFrame_linear (c : QuadraticStepCertificate) (j : Fin 2) :
    c.inputFrame (linearIndex j) = c.input.linearFrame j := by
  simp only [inputFrame, linearIndex, QuadraticDoubleton.affineHull, Fin.addCases_left]

theorem inputFrame_quadratic (c : QuadraticStepCertificate) (j : Fin 3) :
    c.inputFrame (quadraticIndex j) = c.input.quadraticFrame j := by
  simp only [inputFrame, quadraticIndex, QuadraticDoubleton.affineHull,
    Fin.addCases_left, Fin.addCases_right]

theorem inputFrame_remainder (c : QuadraticStepCertificate) (j : Fin 3) :
    c.inputFrame (remainderIndex j) = c.input.remainderFrame j := by
  simp only [inputFrame, remainderIndex, Fin.addCases_right]

theorem baseFrame_linear {c : QuadraticStepCertificate} (h : c.check = true) (j : Fin 2) :
    c.base.inputFrame (linearIndex j) = c.input.linearFrame j := by
  rw [(valid_of_check h).1]
  exact inputFrame_linear c j

theorem baseFrame_quadratic {c : QuadraticStepCertificate} (h : c.check = true) (j : Fin 3) :
    c.base.inputFrame (quadraticIndex j) = c.input.quadraticFrame j := by
  rw [(valid_of_check h).1]
  exact inputFrame_quadratic c j

theorem baseFrame_remainder {c : QuadraticStepCertificate} (h : c.check = true) (j : Fin 3) :
    c.base.inputFrame (remainderIndex j) = c.input.remainderFrame j := by
  rw [(valid_of_check h).1]
  exact inputFrame_remainder c j

theorem hessianColumn_eq (t : ℝ) (x : Space) (A : Fin 2 → RationalVector) (j : Fin 3) (i : Fin 3) :
    QuadraticDoubleton.hessianColumns t x A j i =
      flowHessian t x (rationalVector (A (leftIndex j))) (rationalVector (A (rightIndex j))) i /
        (hessianDivisor j : ℝ) := by
  fin_cases j <;>
    norm_num [QuadraticDoubleton.hessianColumns, leftIndex, rightIndex, hessianDivisor,
      Pi.smul_apply, smul_eq_mul] <;> ring

theorem hessianColumn_mem {c : QuadraticStepCertificate} (h : c.check = true) (j : Fin 3) (i : Fin 3) :
    QuadraticDoubleton.hessianColumns (c.base.position.time : ℝ) (rationalVector c.input.center)
      c.input.linearFrame j i ∈ (c.hessianBox j i).divNat (hessianDivisor j) := by
  rw [hessianColumn_eq]
  apply RationalInterval.divNat_mem
  have hh := (c.hessian j).sound (hessian_checked h j) _ (center_mem h) i
  simpa only [hessian, baseFrame_linear h] using! hh

theorem hessianColumn_tube_mem {c : QuadraticStepCertificate} (h : c.check = true)
    {t : ℝ} (ht : t ∈ Set.Icc 0 (c.base.position.time : ℝ)) (j : Fin 3) (i : Fin 3) :
    QuadraticDoubleton.hessianColumns t (rationalVector c.input.center)
      c.input.linearFrame j i ∈ (c.hessianTube j i).divNat (hessianDivisor j) := by
  rw [hessianColumn_eq]
  apply RationalInterval.divNat_mem
  have hh := (c.hessian j).tube_sound (hessian_checked h j) _ (center_mem h) ht i
  simpa only [hessian, baseFrame_linear h] using! hh

theorem linear_mem {c : QuadraticStepCertificate} (h : c.check = true) (j : Fin 2) (i : Fin 3) :
    flowDerivative (c.base.position.time : ℝ) (rationalVector c.input.center)
      (rationalVector (c.input.linearFrame j)) i ∈ c.linearBox j i := by
  have hh := c.base.derivative_mem (base_checked h) _ (center_mem h) (linearIndex j) i
  simpa only [baseFrame_linear h, linearBox] using! hh

theorem quadratic_mem {c : QuadraticStepCertificate} (h : c.check = true) (j : Fin 3) (i : Fin 3) :
    QuadraticDoubleton.transportedQuadraticColumns (c.base.position.time : ℝ)
      (rationalVector c.input.center) c.input.linearFrame c.input.quadraticFrame j i ∈ c.quadraticBox j i := by
  apply RationalInterval.add_mem
  · have hh := c.base.derivative_mem (base_checked h) _ (center_mem h) (quadraticIndex j) i
    simpa only [baseFrame_quadratic h] using! hh
  · exact hessianColumn_mem h j i

theorem remainder_mem {c : QuadraticStepCertificate} (h : c.check = true) (j : Fin 3) (i : Fin 3) :
    flowDerivative (c.base.position.time : ℝ) (rationalVector c.input.center)
      (rationalVector (c.input.remainderFrame j)) i ∈ c.base.derivativeBox (remainderIndex j) i := by
  have hh := c.base.derivative_mem (base_checked h) _ (center_mem h) (remainderIndex j) i
  simpa only [baseFrame_remainder h] using! hh

theorem linear_tube_mem {c : QuadraticStepCertificate} (h : c.check = true)
    {t : ℝ} (ht : t ∈ Set.Icc 0 (c.base.position.time : ℝ)) (j : Fin 2) (i : Fin 3) :
    flowDerivative t (rationalVector c.input.center) (rationalVector (c.input.linearFrame j)) i ∈
      c.base.derivativeTube (linearIndex j) i := by
  have hh := c.base.derivative_tube_mem (base_checked h) _ (center_mem h) ht (linearIndex j) i
  simpa only [baseFrame_linear h] using! hh

theorem quadratic_tube_mem {c : QuadraticStepCertificate} (h : c.check = true)
    {t : ℝ} (ht : t ∈ Set.Icc 0 (c.base.position.time : ℝ)) (j : Fin 3) (i : Fin 3) :
    QuadraticDoubleton.transportedQuadraticColumns t (rationalVector c.input.center)
      c.input.linearFrame c.input.quadraticFrame j i ∈ c.quadraticTube j i := by
  apply RationalInterval.add_mem
  · have hh := c.base.derivative_tube_mem (base_checked h) _ (center_mem h) ht (quadraticIndex j) i
    simpa only [baseFrame_quadratic h] using! hh
  · exact hessianColumn_tube_mem h ht j i

theorem remainder_tube_mem {c : QuadraticStepCertificate} (h : c.check = true)
    {t : ℝ} (ht : t ∈ Set.Icc 0 (c.base.position.time : ℝ)) (j : Fin 3) (i : Fin 3) :
    flowDerivative t (rationalVector c.input.center) (rationalVector (c.input.remainderFrame j)) i ∈
      c.base.derivativeTube (remainderIndex j) i := by
  have hh := c.base.derivative_tube_mem (base_checked h) _ (center_mem h) ht (remainderIndex j) i
  simpa only [baseFrame_remainder h] using! hh

theorem rowBox_mem (a : RationalVector) {B : JetChecker.Box} {v : Space}
    (hv : ∀ i, v i ∈ B i) : rationalRow a v ∈ rowBox a B := by
  rw [rationalRow_apply]
  exact RationalInterval.sum_mem Finset.univ _ _ fun i _ =>
    RationalInterval.mul_mem (RationalInterval.mem_point _) (hv i)

theorem differenceBox_mem {B : JetChecker.Box} {v : Space} (hv : ∀ i, v i ∈ B i)
    (w : RationalVector) : ∀ i, (v - rationalVector w) i ∈ differenceBox B w i := by
  intro i
  simpa only [Pi.sub_apply, rationalVector, Rat.cast_neg, ← sub_eq_add_neg] using!
    RationalInterval.add_mem (hv i) (RationalInterval.mem_point (-w i))

/-- Sup-norm version of the inverse-row estimate, matching the norm used
by the cubic remainder theorem. -/
theorem rationalRow_supNorm_le (a : RationalVector) (v : Space) :
    |rationalRow a v| ≤ (rowMagnitude a : ℝ) * ‖v‖ := by
  rw [rationalRow_apply]
  calc
    _ ≤ ∑ i, |(a i : ℝ) * v i| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ i, |(a i : ℝ)| * ‖v‖ := by
      apply Finset.sum_le_sum
      intro i _
      rw [abs_mul]
      exact mul_le_mul_of_nonneg_left (norm_le_pi_norm v i) (abs_nonneg _)
    _ = _ := by simp [rowMagnitude, Finset.sum_mul]

end ABCFlow.QuadraticStepCertificate
