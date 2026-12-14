/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.AffineFrameBounds

/-! Actual endpoint derivative bounds suffice for the projected affine
remainder. No derivative tube or unused raw remainder check is a premise. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.AffineStepCertificate

theorem transformed_remainder_mem_of_bounds {m : ℕ} (c : AffineStepCertificate m)
    (hp : c.position.check = true)
    (ht : TrigInterval.magnitude (RationalInterval.point c.position.time) < 1/3)
    (x : Space) (hx : ∀ i, x i ∈ c.position.initialBox i)
    (hd : ∀ j i, flowDerivative (c.position.time : ℝ) x (rationalVector (c.inputFrame j)) i ∈ c.derivativeBox j i)
    (ξ : Fin m → ℝ) (hξ : ∀ j, ξ j ∈ c.parameters j) (a : RationalVector) :
    rationalRow a (coverFlow (c.position.time : ℝ) (x + affineCombination c.inputFrame ξ) -
      rationalVector c.outputCenter - affineCombination c.outputFrame ξ) ∈ c.transformedRemainder a := by
  let t : ℝ := c.position.time
  let δ := affineCombination c.inputFrame ξ
  let p := coverFlow t x - rationalVector c.outputCenter +
    ∑ j, ξ j • (flowDerivative t x (rationalVector (c.inputFrame j)) - rationalVector (c.outputFrame j))
  have hpm : rationalRow a p ∈ (c.transformedCenter a).add
      (RationalInterval.sum Finset.univ (fun j => (c.parameters j).mul (c.transformedColumn a j))) := by
    rw [show p = coverFlow t x - rationalVector c.outputCenter +
      ∑ j, ξ j • (flowDerivative t x (rationalVector (c.inputFrame j)) - rationalVector (c.outputFrame j)) from rfl,
      map_add]
    apply RationalInterval.add_mem
    · rw [rationalRow_apply]
      apply RationalInterval.sum_mem
      intro i _
      apply RationalInterval.mul_mem (RationalInterval.mem_point (a i))
      simpa only [Rat.cast_neg, ← sub_eq_add_neg] using! RationalInterval.add_mem
        (c.position.sound hp x hx i) (RationalInterval.mem_point (-c.outputCenter i))
    · simp only [map_sum, map_smul, smul_eq_mul]
      apply RationalInterval.sum_mem
      intro j _
      apply RationalInterval.mul_mem (hξ j)
      rw [rationalRow_apply]
      apply RationalInterval.sum_mem
      intro i _
      apply RationalInterval.mul_mem (RationalInterval.mem_point (a i))
      simpa only [Rat.cast_neg, ← sub_eq_add_neg] using! RationalInterval.add_mem
        (hd j i) (RationalInterval.mem_point (-c.outputFrame j i))
  have hlin : flowDerivative t x δ = ∑ j, ξ j • flowDerivative t x (rationalVector (c.inputFrame j)) := by
    simp only [δ, affineCombination, map_sum, map_smul]
  have hp' : p = coverFlow t x - rationalVector c.outputCenter + flowDerivative t x δ -
      affineCombination c.outputFrame ξ := by
    dsimp only [p]
    simp only [smul_sub, Finset.sum_sub_distrib]
    rw [← hlin]
    simp only [affineCombination]
    abel
  apply RationalInterval.pad_mem hpm
  rw [← map_sub, hp']
  have he : (coverFlow t (x + δ) - rationalVector c.outputCenter - affineCombination c.outputFrame ξ) -
      (coverFlow t x - rationalVector c.outputCenter + flowDerivative t x δ - affineCombination c.outputFrame ξ) =
        coverFlow t (x + δ) - coverFlow t x - flowDerivative t x δ := by abel
  change |rationalRow a ((coverFlow t (x + δ) - rationalVector c.outputCenter - affineCombination c.outputFrame ξ) -
      (coverFlow t x - rationalVector c.outputCenter + flowDerivative t x δ - affineCombination c.outputFrame ξ))| ≤ _
  rw [he]
  apply (rationalRow_abs_le a _).trans
  rw [Rat.cast_mul]
  exact mul_le_mul_of_nonneg_left
    (RationalTransportBounds.affine_error_le ht
      (RationalInterval.mem_point c.position.time) x (c.inputOffset_mem ξ hξ))
    (by exact_mod_cast rowMagnitude_nonneg a)

end ABCFlow.AffineStepCertificate
