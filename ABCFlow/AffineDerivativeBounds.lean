/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.AffineFrameBounds
import ABCFlow.AffineStepTube

/-!
# Derivative transport over every point of an affine set

The differentiated coefficient tables at the centre are reused. A proved
curvature pad covers the change of derivative across the full input set.
Applying an inverse row before interval boxing retains the cancellation
in each transported column.
-/

set_option autoImplicit false

namespace ABCFlow.AffineStepCertificate

def inputVectorBox {m : ℕ} (c : AffineStepCertificate m)
    (U : Fin m → RationalInterval) : JetChecker.Box :=
  ({c with parameters := U}).inputOffset

theorem inputVectorBox_mem {m : ℕ} (c : AffineStepCertificate m)
    {U : Fin m → RationalInterval} {ζ : Fin m → ℝ} (hζ : ∀ j, ζ j ∈ U j) (i : Fin 3) :
    affineCombination c.inputFrame ζ i ∈ c.inputVectorBox U i :=
  ({c with parameters := U}).inputOffset_mem ζ hζ i

def DerivativeRadiiValid {m : ℕ} (c : AffineStepCertificate m)
    (U : Fin m → RationalInterval) (r s : ℚ) : Prop :=
  0 ≤ r ∧ RationalTransportBounds.boxSquaredMagnitude c.inputOffset ≤ r ^ 2 ∧
    0 ≤ s ∧ RationalTransportBounds.boxSquaredMagnitude (c.inputVectorBox U) ≤ s ^ 2

instance {m : ℕ} (c : AffineStepCertificate m) (U : Fin m → RationalInterval) (r s : ℚ) :
    Decidable (c.DerivativeRadiiValid U r s) := by
  unfold DerivativeRadiiValid
  infer_instance

def transformedDerivativeRemainder {m : ℕ} (c : AffineStepCertificate m)
    (U : Fin m → RationalInterval) (r s : ℚ) (a : RationalVector) : RationalInterval :=
  (RationalInterval.sum Finset.univ (fun j => (U j).mul (c.transformedColumn a j))).pad
    (rowMagnitude a * RationalTransportBounds.derivativePad
      (RationalInterval.point c.position.time) r s)

/-- Every state and every represented direction are included. The output
frame uses the same direction coefficients as the input frame. -/
theorem transformed_derivative_remainder_mem {m : ℕ} (c : AffineStepCertificate m)
    (h : c.check = true) (x : Space) (hx : ∀ i, x i ∈ c.position.initialBox i)
    {ξ ζ : Fin m → ℝ} (hξ : ∀ j, ξ j ∈ c.parameters j)
    {U : Fin m → RationalInterval} (hζ : ∀ j, ζ j ∈ U j)
    {r s : ℚ} (hrs : c.DerivativeRadiiValid U r s) (a : RationalVector) :
    rationalRow a (flowDerivative (c.position.time : ℝ)
      (x + affineCombination c.inputFrame ξ) (affineCombination c.inputFrame ζ) -
        affineCombination c.outputFrame ζ) ∈ c.transformedDerivativeRemainder U r s a := by
  let t : ℝ := c.position.time
  let δ := affineCombination c.inputFrame ξ
  let u := affineCombination c.inputFrame ζ
  let p := flowDerivative t x u - affineCombination c.outputFrame ζ
  have hp : rationalRow a p ∈ RationalInterval.sum Finset.univ
      (fun j => (U j).mul (c.transformedColumn a j)) := by
    have he : p = ∑ j, ζ j •
        (flowDerivative t x (rationalVector (c.inputFrame j)) - rationalVector (c.outputFrame j)) := by
      simp only [p, u, affineCombination, map_sum, map_smul, smul_sub, Finset.sum_sub_distrib]
    rw [he]
    simp only [map_sum, map_smul, smul_eq_mul]
    apply RationalInterval.sum_mem
    intro j _
    apply RationalInterval.mul_mem (hζ j)
    rw [rationalRow_apply]
    apply RationalInterval.sum_mem
    intro i _
    apply RationalInterval.mul_mem (RationalInterval.mem_point (a i))
    simpa only [Rat.cast_neg, ← sub_eq_add_neg] using! RationalInterval.add_mem
      (c.derivative_mem h x hx j i) (RationalInterval.mem_point (-c.outputFrame j i))
  apply RationalInterval.pad_mem hp
  rw [← map_sub]
  have he : (flowDerivative t (x + δ) u - affineCombination c.outputFrame ζ) - p =
      flowDerivative t (x + δ) u - flowDerivative t x u := by dsimp only [p]; abel
  change |rationalRow a ((flowDerivative t (x + δ) u - affineCombination c.outputFrame ζ) - p)| ≤ _
  rw [he]
  apply (rationalRow_abs_le a _).trans
  rw [Rat.cast_mul]
  exact mul_le_mul_of_nonneg_left
    (RationalTransportBounds.derivative_error_le (valid_of_check h).1
      (RationalInterval.mem_point c.position.time) x (c.inputOffset_mem ξ hξ)
      (c.inputVectorBox_mem hζ) hrs.1 hrs.2.1 hrs.2.2.1 hrs.2.2.2)
    (by exact_mod_cast rowMagnitude_nonneg a)

def derivativeTubeCandidate {m : ℕ} (c : AffineStepCertificate m)
    (U : Fin m → RationalInterval) (r s : ℚ) (i : Fin 3) : RationalInterval :=
  (RationalInterval.sum Finset.univ (fun j => (U j).mul (c.derivativeTube j i))).pad
    (RationalTransportBounds.derivativePad ⟨0, c.position.time⟩ r s)

/-- The same derivative record covers every physical time in the step. -/
theorem derivative_tube_candidate_mem {m : ℕ} (c : AffineStepCertificate m)
    (h : c.check = true) (x : Space) (hx : ∀ i, x i ∈ c.position.initialBox i)
    {ξ ζ : Fin m → ℝ} (hξ : ∀ j, ξ j ∈ c.parameters j)
    {U : Fin m → RationalInterval} (hζ : ∀ j, ζ j ∈ U j)
    {r s : ℚ} (hrs : c.DerivativeRadiiValid U r s)
    {t : ℝ} (ht : t ∈ Set.Icc 0 (c.position.time : ℝ)) (i : Fin 3) :
    flowDerivative t (x + affineCombination c.inputFrame ξ) (affineCombination c.inputFrame ζ) i ∈
      c.derivativeTubeCandidate U r s i := by
  let δ := affineCombination c.inputFrame ξ
  let u := affineCombination c.inputFrame ζ
  have hp : flowDerivative t x u i ∈ RationalInterval.sum Finset.univ
      (fun j => (U j).mul (c.derivativeTube j i)) := by
    have hh := RationalInterval.sum_mem Finset.univ _ _ (fun j _ =>
      RationalInterval.mul_mem (hζ j) (c.derivative_tube_mem h x hx ht j i))
    simpa only [u, affineCombination, map_sum, map_smul, Finset.sum_apply, Pi.smul_apply,
      smul_eq_mul] using! hh
  apply RationalInterval.pad_mem hp
  have hc : |(flowDerivative t (x + δ) u - flowDerivative t x u) i| ≤
      euclideanNorm (flowDerivative t (x + δ) u - flowDerivative t x u) :=
    PiLp.norm_apply_le (WithLp.toLp 2 (flowDerivative t (x + δ) u - flowDerivative t x u)) i
  exact hc.trans (RationalTransportBounds.derivative_error_le (tube_time_small h)
    (show t ∈ (⟨0, c.position.time⟩ : RationalInterval) from ⟨by simpa using ht.1, ht.2⟩)
    x (c.inputOffset_mem ξ hξ) (c.inputVectorBox_mem hζ)
    hrs.1 hrs.2.1 hrs.2.2.1 hrs.2.2.2)

end ABCFlow.AffineStepCertificate
