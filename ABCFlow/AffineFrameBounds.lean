/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.AffineStepChecker

/-!
# Transforming affine error terms before interval boxing

Applying an inverse frame to each transported column preserves cancellation
that would be lost by first enclosing their sum in a world-coordinate box.
-/

set_option autoImplicit false

namespace ABCFlow

def rationalRow (a : RationalVector) : Space →L[ℝ] ℝ :=
  ∑ i, (a i : ℝ) • ContinuousLinearMap.proj i

theorem rationalRow_apply (a : RationalVector) (v : Space) :
    rationalRow a v = ∑ i, (a i : ℝ) * v i := by
  simp [rationalRow]

def rowMagnitude (a : RationalVector) : ℚ := ∑ i, |a i|

theorem rowMagnitude_nonneg (a : RationalVector) : 0 ≤ rowMagnitude a :=
  Finset.sum_nonneg fun _ _ => abs_nonneg _

theorem rationalRow_abs_le (a : RationalVector) (v : Space) :
    |rationalRow a v| ≤ (rowMagnitude a : ℝ) * euclideanNorm v := by
  rw [rationalRow_apply]
  calc
    _ ≤ ∑ i, |(a i : ℝ) * v i| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ i, |(a i : ℝ)| * euclideanNorm v := by
      apply Finset.sum_le_sum
      intro i _
      rw [abs_mul]
      exact mul_le_mul_of_nonneg_left (PiLp.norm_apply_le (WithLp.toLp 2 v) i) (abs_nonneg _)
    _ = _ := by simp [rowMagnitude, Finset.sum_mul]

namespace AffineStepCertificate

def transformedCenter {m : ℕ} (c : AffineStepCertificate m) (a : RationalVector) : RationalInterval :=
  RationalInterval.sum Finset.univ (fun i => (RationalInterval.point (a i)).mul
    ((c.position.outputBox i).add (RationalInterval.point (-c.outputCenter i))))

def transformedColumn {m : ℕ} (c : AffineStepCertificate m) (a : RationalVector) (j : Fin m) : RationalInterval :=
  RationalInterval.sum Finset.univ (fun i => (RationalInterval.point (a i)).mul
    ((c.derivativeBox j i).add (RationalInterval.point (-c.outputFrame j i))))

def transformedRemainder {m : ℕ} (c : AffineStepCertificate m) (a : RationalVector) : RationalInterval :=
  ((c.transformedCenter a).add (RationalInterval.sum Finset.univ (fun j =>
    (c.parameters j).mul (c.transformedColumn a j)))).pad
      (rowMagnitude a * RationalTransportBounds.affinePad
        (RationalInterval.point c.position.time) c.inputOffset)

theorem transformed_remainder_mem {m : ℕ} (c : AffineStepCertificate m) (h : c.check = true)
    (x : Space) (hx : ∀ i, x i ∈ c.position.initialBox i) (ξ : Fin m → ℝ)
    (hξ : ∀ j, ξ j ∈ c.parameters j) (a : RationalVector) :
    rationalRow a (coverFlow (c.position.time : ℝ) (x + affineCombination c.inputFrame ξ) -
      rationalVector c.outputCenter - affineCombination c.outputFrame ξ) ∈ c.transformedRemainder a := by
  let t : ℝ := c.position.time
  let δ := affineCombination c.inputFrame ξ
  let p := coverFlow t x - rationalVector c.outputCenter +
    ∑ j, ξ j • (flowDerivative t x (rationalVector (c.inputFrame j)) - rationalVector (c.outputFrame j))
  have hp : rationalRow a p ∈ (c.transformedCenter a).add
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
        (c.position.sound (position_checked h) x hx i) (RationalInterval.mem_point (-c.outputCenter i))
    · simp only [map_sum, map_smul, smul_eq_mul]
      apply RationalInterval.sum_mem
      intro j _
      apply RationalInterval.mul_mem (hξ j)
      rw [rationalRow_apply]
      apply RationalInterval.sum_mem
      intro i _
      apply RationalInterval.mul_mem (RationalInterval.mem_point (a i))
      simpa only [Rat.cast_neg, ← sub_eq_add_neg] using! RationalInterval.add_mem
        (c.derivative_mem h x hx j i) (RationalInterval.mem_point (-c.outputFrame j i))
  have hlin : flowDerivative t x δ = ∑ j, ξ j • flowDerivative t x (rationalVector (c.inputFrame j)) := by
    simp only [δ, affineCombination, map_sum, map_smul]
  have hp' : p = coverFlow t x - rationalVector c.outputCenter + flowDerivative t x δ -
      affineCombination c.outputFrame ξ := by
    dsimp only [p]
    simp only [smul_sub, Finset.sum_sub_distrib]
    rw [← hlin]
    simp only [affineCombination]
    abel
  apply RationalInterval.pad_mem hp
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
    (RationalTransportBounds.affine_error_le (valid_of_check h).1
      (RationalInterval.mem_point c.position.time) x (c.inputOffset_mem ξ hξ))
    (by exact_mod_cast rowMagnitude_nonneg a)

end AffineStepCertificate
end ABCFlow
