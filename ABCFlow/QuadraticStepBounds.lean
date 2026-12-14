/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuadraticCoefficientBounds

/-! # Whole-set bounds for an accepted quadratic step -/

set_option autoImplicit false

namespace ABCFlow.QuadraticStepCertificate

def outputPolynomial (c : QuadraticStepCertificate) (ξ : Fin 2 → ℝ) : Space :=
  rationalVector c.output.center + affineCombination c.output.linearFrame ξ +
    affineCombination c.output.quadraticFrame (QuadraticDoubleton.monomials ξ)

theorem predictor_error_mem (c : QuadraticStepCertificate) (h : c.check = true)
    {ξ : Fin 2 → ℝ} {η : Fin 3 → ℝ}
    (hξ : ∀ j, ξ j ∈ c.input.parameters j) (hη : ∀ j, η j ∈ c.input.remainderBox j)
    (a : RationalVector) :
    rationalRow a (c.input.transportedPoint (c.base.position.time : ℝ) ξ η - c.outputPolynomial ξ) ∈
      c.transformedPredictorError a := by
  let t : ℝ := c.base.position.time
  let x := rationalVector c.input.center
  have he : c.input.transportedPoint t ξ η - c.outputPolynomial ξ =
      ((coverFlow t x - rationalVector c.output.center +
        ∑ j, ξ j • (flowDerivative t x (rationalVector (c.input.linearFrame j)) -
          rationalVector (c.output.linearFrame j))) +
        ∑ j, QuadraticDoubleton.monomials ξ j •
          (QuadraticDoubleton.transportedQuadraticColumns t x c.input.linearFrame c.input.quadraticFrame j -
            rationalVector (c.output.quadraticFrame j))) +
        ∑ j, η j • flowDerivative t x (rationalVector (c.input.remainderFrame j)) := by
    simp only [QuadraticDoubleton.transportedPoint, outputPolynomial, affineCombination,
      map_sum, map_smul, smul_sub, Finset.sum_sub_distrib, x]
    abel
  change rationalRow a (c.input.transportedPoint t ξ η - c.outputPolynomial ξ) ∈ _
  rw [he, map_add, map_add, map_add]
  apply RationalInterval.add_mem
  · apply RationalInterval.add_mem
    · apply RationalInterval.add_mem
      · exact rowBox_mem a (differenceBox_mem
          (c.base.position.sound (AffineStepCertificate.position_checked (base_checked h)) _
            (center_mem h)) c.output.center)
      · simp only [map_sum, map_smul, smul_eq_mul]
        apply RationalInterval.sum_mem
        intro j _
        exact RationalInterval.mul_mem (hξ j) (rowBox_mem a
          (differenceBox_mem (linear_mem h j) (c.output.linearFrame j)))
    · simp only [map_sum, map_smul, smul_eq_mul]
      apply RationalInterval.sum_mem
      intro j _
      exact RationalInterval.mul_mem (QuadraticDoubleton.monomials_mem hξ j) (rowBox_mem a
        (differenceBox_mem (quadratic_mem h j) (c.output.quadraticFrame j)))
  · simp only [map_sum, map_smul, smul_eq_mul]
    apply RationalInterval.sum_mem
    intro j _
    exact RationalInterval.mul_mem (hη j) (rowBox_mem a (remainder_mem h j))

/-- Each transformed coefficient is enclosed before multiplying by its
parameter interval. The final pad is in the same coordinate sup norm as
the proved cubic error. -/
theorem transformed_remainder_mem (c : QuadraticStepCertificate) (h : c.check = true)
    {ξ : Fin 2 → ℝ} {η : Fin 3 → ℝ}
    (hξ : ∀ j, ξ j ∈ c.input.parameters j) (hη : ∀ j, η j ∈ c.input.remainderBox j)
    (a : RationalVector) :
    rationalRow a (coverFlow (c.base.position.time : ℝ) (c.input.point ξ η) - c.outputPolynomial ξ) ∈
      c.transformedRemainder a := by
  apply RationalInterval.pad_mem (c.predictor_error_mem h hξ hη a)
  rw [← map_sub]
  have he : (coverFlow (c.base.position.time : ℝ) (c.input.point ξ η) - c.outputPolynomial ξ) -
      (c.input.transportedPoint (c.base.position.time : ℝ) ξ η - c.outputPolynomial ξ) =
        coverFlow (c.base.position.time : ℝ) (c.input.point ξ η) -
          c.input.transportedPoint (c.base.position.time : ℝ) ξ η := by abel
  rw [he]
  apply (rationalRow_supNorm_le a _).trans
  rw [Rat.cast_mul]
  apply mul_le_mul_of_nonneg_left _ (Rat.cast_nonneg.mpr (rowMagnitude_nonneg a))
  exact c.input.transportedPoint_error_le
    (by linarith [(AffineStepCertificate.valid_of_check (base_checked h)).1])
    (RationalInterval.mem_point c.base.position.time) hξ hη

theorem predictor_tube_mem (c : QuadraticStepCertificate) (h : c.check = true)
    {ξ : Fin 2 → ℝ} {η : Fin 3 → ℝ}
    (hξ : ∀ j, ξ j ∈ c.input.parameters j) (hη : ∀ j, η j ∈ c.input.remainderBox j)
    {t : ℝ} (ht : t ∈ Set.Icc 0 (c.base.position.time : ℝ)) (i : Fin 3) :
    c.input.transportedPoint t ξ η i ∈ c.predictorTube i := by
  simp only [QuadraticDoubleton.transportedPoint, affineCombination, map_sum, map_smul,
    Finset.sum_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
  apply RationalInterval.add_mem
  · apply RationalInterval.add_mem
    · apply RationalInterval.add_mem
      · exact c.base.position.tube_sound (AffineStepCertificate.position_checked (base_checked h)) _
          (center_mem h) ht i
      · apply RationalInterval.sum_mem
        intro j _
        exact RationalInterval.mul_mem (hξ j) (linear_tube_mem h ht j i)
    · apply RationalInterval.sum_mem
      intro j _
      exact RationalInterval.mul_mem (QuadraticDoubleton.monomials_mem hξ j) (quadratic_tube_mem h ht j i)
  · apply RationalInterval.sum_mem
    intro j _
    exact RationalInterval.mul_mem (hη j) (remainder_tube_mem h ht j i)

theorem tube_candidate_mem (c : QuadraticStepCertificate) (h : c.check = true)
    {ξ : Fin 2 → ℝ} {η : Fin 3 → ℝ}
    (hξ : ∀ j, ξ j ∈ c.input.parameters j) (hη : ∀ j, η j ∈ c.input.remainderBox j)
    {t : ℝ} (ht : t ∈ Set.Icc 0 (c.base.position.time : ℝ)) (i : Fin 3) :
    coverFlow t (c.input.point ξ η) i ∈ c.tubeCandidate i := by
  apply RationalInterval.pad_mem (c.predictor_tube_mem h hξ hη ht i)
  have hb := c.input.transportedPoint_error_le
    (show TrigInterval.magnitude ⟨0, c.base.position.time⟩ < 1 / 2 from
      lt_trans (AffineStepCertificate.tube_time_small (base_checked h)) (by norm_num))
    (show t ∈ (⟨0, c.base.position.time⟩ : RationalInterval) from ⟨by simpa using ht.1, ht.2⟩) hξ hη
  exact (norm_le_pi_norm (coverFlow t (c.input.point ξ η) - c.input.transportedPoint t ξ η) i).trans hb

end ABCFlow.QuadraticStepCertificate
