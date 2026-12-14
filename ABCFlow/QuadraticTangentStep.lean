/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuadraticTangentModel

/-! # Checked original-direction transport in a quadratic source model -/

set_option autoImplicit false

namespace ABCFlow

structure QuadraticTangentStepCertificate where
  position : QuadraticStepCertificate
  inputBox : Fin 2 → JetChecker.Box
  outputBox : Fin 2 → JetChecker.Box
  tubeBox : Fin 2 → JetChecker.Box

namespace QuadraticTangentStepCertificate

open QuadraticStepCertificate

def transformedPredictorError (c : QuadraticTangentStepCertificate) (j : Fin 2)
    (a : RationalVector) : RationalInterval :=
  ((rowBox a (differenceBox (c.position.linearBox j) (c.position.output.linearFrame j))).add
    (RationalInterval.sum Finset.univ fun k =>
      (QuadraticDoubleton.monomialDirectionBox c.position.input.parameters j k).mul
        (rowBox a (differenceBox (c.position.quadraticBox k) (c.position.output.quadraticFrame k))))).add
    (RationalInterval.sum Finset.univ fun k => (c.inputBox j k).mul
      (rowBox a (c.position.base.derivativeBox (remainderIndex k))))

def transformedRemainder (c : QuadraticTangentStepCertificate) (j : Fin 2)
    (a : RationalVector) : RationalInterval :=
  (c.transformedPredictorError j a).pad (rowMagnitude a * c.position.input.tangentPad c.inputBox
    (RationalInterval.point c.position.base.position.time) j)

def predictorTube (c : QuadraticTangentStepCertificate) (j : Fin 2) (i : Fin 3) : RationalInterval :=
  ((c.position.base.derivativeTube (linearIndex j) i).add
    (RationalInterval.sum Finset.univ fun k =>
      (QuadraticDoubleton.monomialDirectionBox c.position.input.parameters j k).mul (c.position.quadraticTube k i))).add
    (RationalInterval.sum Finset.univ fun k => (c.inputBox j k).mul
      (c.position.base.derivativeTube (remainderIndex k) i))

def tubeCandidate (c : QuadraticTangentStepCertificate) (j : Fin 2) (i : Fin 3) : RationalInterval :=
  (c.predictorTube j i).pad (c.position.input.tangentPad c.inputBox ⟨0, c.position.base.position.time⟩ j)

def Valid (c : QuadraticTangentStepCertificate) : Prop :=
  (∀ j : Fin 2, ∀ i : Fin 3,
    (c.transformedRemainder j (c.position.inverse i)).Included (c.outputBox j i)) ∧
  ∀ j : Fin 2, ∀ i : Fin 3, (c.tubeCandidate j i).Included (c.tubeBox j i)

instance (c : QuadraticTangentStepCertificate) : Decidable c.Valid := by
  unfold Valid
  infer_instance

def check (c : QuadraticTangentStepCertificate) : Bool := c.position.check && decide c.Valid

theorem check_of_parts (c : QuadraticTangentStepCertificate) (hp : c.position.check = true) (hv : c.Valid) :
    c.check = true := by
  rw [check, Bool.and_eq_true]
  exact ⟨hp, decide_eq_true hv⟩

theorem position_checked {c : QuadraticTangentStepCertificate} (h : c.check = true) : c.position.check = true := by
  simp only [check, Bool.and_eq_true] at h
  exact h.1

theorem valid_of_check {c : QuadraticTangentStepCertificate} (h : c.check = true) : c.Valid := by
  simp only [check, Bool.and_eq_true] at h
  exact of_decide_eq_true h.2

theorem predictor_error_mem (c : QuadraticTangentStepCertificate) (h : c.check = true)
    {ξ : Fin 2 → ℝ} {ζ : Fin 3 → ℝ} {j : Fin 2}
    (hξ : ∀ k, ξ k ∈ c.position.input.parameters k) (hζ : ∀ k, ζ k ∈ c.inputBox j k) (a : RationalVector) :
    rationalRow a (c.position.input.transportedDirection (c.position.base.position.time : ℝ) ξ j ζ -
      c.position.output.nominalDirection ξ j) ∈ c.transformedPredictorError j a := by
  let t : ℝ := c.position.base.position.time
  let x := rationalVector c.position.input.center
  have hp := position_checked h
  have he : c.position.input.transportedDirection t ξ j ζ - c.position.output.nominalDirection ξ j =
      (flowDerivative t x (rationalVector (c.position.input.linearFrame j)) -
        rationalVector (c.position.output.linearFrame j)) +
      (∑ k, QuadraticDoubleton.monomialDirection ξ j k •
        (QuadraticDoubleton.transportedQuadraticColumns t x c.position.input.linearFrame
          c.position.input.quadraticFrame k - rationalVector (c.position.output.quadraticFrame k))) +
      ∑ k, ζ k • flowDerivative t x (rationalVector (c.position.input.remainderFrame k)) := by
    simp only [QuadraticDoubleton.transportedDirection, QuadraticDoubleton.nominalDirection,
      affineCombination, map_sum, map_smul, smul_sub, Finset.sum_sub_distrib, x]
    abel
  change rationalRow a (c.position.input.transportedDirection t ξ j ζ - c.position.output.nominalDirection ξ j) ∈ _
  rw [he, map_add, map_add]
  apply RationalInterval.add_mem
  · apply RationalInterval.add_mem
    · exact rowBox_mem a (differenceBox_mem (linear_mem hp j) (c.position.output.linearFrame j))
    · simp only [map_sum, map_smul, smul_eq_mul]
      apply RationalInterval.sum_mem
      intro k _
      exact RationalInterval.mul_mem (QuadraticDoubleton.monomialDirection_mem hξ j k)
        (rowBox_mem a (differenceBox_mem (quadratic_mem hp k) (c.position.output.quadraticFrame k)))
  · simp only [map_sum, map_smul, smul_eq_mul]
    apply RationalInterval.sum_mem
    intro k _
    exact RationalInterval.mul_mem (hζ k) (rowBox_mem a (remainder_mem hp k))

theorem transformed_remainder_mem (c : QuadraticTangentStepCertificate) (h : c.check = true)
    {ξ : Fin 2 → ℝ} {η ζ : Fin 3 → ℝ} {j : Fin 2}
    (hξ : ∀ k, ξ k ∈ c.position.input.parameters k)
    (hη : ∀ k, η k ∈ c.position.input.remainderBox k) (hζ : ∀ k, ζ k ∈ c.inputBox j k) (a : RationalVector) :
    rationalRow a (flowDerivative (c.position.base.position.time : ℝ) (c.position.input.point ξ η)
      (c.position.input.nominalDirection ξ j + affineCombination c.position.input.remainderFrame ζ) -
      c.position.output.nominalDirection ξ j) ∈ c.transformedRemainder j a := by
  apply RationalInterval.pad_mem (c.predictor_error_mem h hξ hζ a)
  rw [← map_sub]
  have he : (flowDerivative (c.position.base.position.time : ℝ) (c.position.input.point ξ η)
      (c.position.input.nominalDirection ξ j + affineCombination c.position.input.remainderFrame ζ) -
      c.position.output.nominalDirection ξ j) -
      (c.position.input.transportedDirection (c.position.base.position.time : ℝ) ξ j ζ -
        c.position.output.nominalDirection ξ j) =
      flowDerivative (c.position.base.position.time : ℝ) (c.position.input.point ξ η)
        (c.position.input.nominalDirection ξ j + affineCombination c.position.input.remainderFrame ζ) -
        c.position.input.transportedDirection (c.position.base.position.time : ℝ) ξ j ζ := by abel
  rw [he]
  apply (rationalRow_supNorm_le a _).trans
  rw [Rat.cast_mul]
  apply mul_le_mul_of_nonneg_left _ (Rat.cast_nonneg.mpr (rowMagnitude_nonneg a))
  exact c.position.input.transportedDirection_error_le
    (by linarith [(AffineStepCertificate.valid_of_check (base_checked (position_checked h))).1])
    (RationalInterval.mem_point c.position.base.position.time) hξ hη hζ

theorem predictor_tube_mem (c : QuadraticTangentStepCertificate) (h : c.check = true)
    {ξ : Fin 2 → ℝ} {ζ : Fin 3 → ℝ} {j : Fin 2}
    (hξ : ∀ k, ξ k ∈ c.position.input.parameters k) (hζ : ∀ k, ζ k ∈ c.inputBox j k)
    {t : ℝ} (ht : t ∈ Set.Icc 0 (c.position.base.position.time : ℝ)) (i : Fin 3) :
    c.position.input.transportedDirection t ξ j ζ i ∈ c.predictorTube j i := by
  have hp := position_checked h
  simp only [QuadraticDoubleton.transportedDirection, affineCombination, map_sum, map_smul,
    Finset.sum_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
  apply RationalInterval.add_mem
  · apply RationalInterval.add_mem
    · exact linear_tube_mem hp ht j i
    · apply RationalInterval.sum_mem
      intro k _
      exact RationalInterval.mul_mem (QuadraticDoubleton.monomialDirection_mem hξ j k)
        (quadratic_tube_mem hp ht k i)
  · apply RationalInterval.sum_mem
    intro k _
    exact RationalInterval.mul_mem (hζ k) (remainder_tube_mem hp ht k i)

/-- Both the base point and the tangent vary over their full represented
domains. The conclusion encloses the actual spatial derivative. -/
theorem sound (c : QuadraticTangentStepCertificate) (h : c.check = true)
    {ξ : Fin 2 → ℝ} {y u : Space} {j : Fin 2}
    (hy : c.position.input.MemAt ξ y) (hu : c.position.input.TangentMem c.inputBox ξ j u) :
    c.position.output.TangentMem c.outputBox ξ j
      (flowDerivative (c.position.base.position.time : ℝ) y u) := by
  obtain ⟨hξ, η, hη, rfl⟩ := hy
  obtain ⟨ζ, hζ, rfl⟩ := hu
  let r := flowDerivative (c.position.base.position.time : ℝ) (c.position.input.point ξ η)
    (c.position.input.nominalDirection ξ j + affineCombination c.position.input.remainderFrame ζ) -
      c.position.output.nominalDirection ξ j
  let ζ' := c.position.recenter.coordinates r
  have hr : affineCombination c.position.output.remainderFrame ζ' = r :=
    c.position.recenter.reconstruct
      (QuadraticStepCertificate.valid_of_check (position_checked h)).2.2.2.2.1 r
  refine ⟨ζ', ?_, ?_⟩
  · intro i
    apply RationalInterval.mem_of_included ((valid_of_check h).1 j i)
    have hh := c.transformed_remainder_mem h hξ hη hζ (c.position.inverse i)
    simpa only [rationalRow_apply, ζ', r, FrameRecenterCertificate.coordinates, recenter] using hh
  · rw [hr]
    dsimp only [r]
    abel

theorem tube_sound (c : QuadraticTangentStepCertificate) (h : c.check = true)
    {ξ : Fin 2 → ℝ} {y u : Space} {j : Fin 2}
    (hy : c.position.input.MemAt ξ y) (hu : c.position.input.TangentMem c.inputBox ξ j u)
    {t : ℝ} (ht : t ∈ Set.Icc 0 (c.position.base.position.time : ℝ)) :
    ∀ i, flowDerivative t y u i ∈ c.tubeBox j i := by
  obtain ⟨hξ, η, hη, rfl⟩ := hy
  obtain ⟨ζ, hζ, rfl⟩ := hu
  intro i
  apply RationalInterval.mem_of_included ((valid_of_check h).2 j i)
  apply RationalInterval.pad_mem (c.predictor_tube_mem h hξ hζ ht i)
  have hb := c.position.input.transportedDirection_error_le
    (show TrigInterval.magnitude ⟨0, c.position.base.position.time⟩ < 1 / 2 from
      lt_trans (AffineStepCertificate.tube_time_small (base_checked (position_checked h))) (by norm_num))
    (show t ∈ (⟨0, c.position.base.position.time⟩ : RationalInterval) from ⟨by simpa using ht.1, ht.2⟩)
    hξ hη hζ
  exact (norm_le_pi_norm (flowDerivative t (c.position.input.point ξ η)
    (c.position.input.nominalDirection ξ j + affineCombination c.position.input.remainderFrame ζ) -
      c.position.input.transportedDirection t ξ j ζ) i).trans hb

end QuadraticTangentStepCertificate
end ABCFlow
