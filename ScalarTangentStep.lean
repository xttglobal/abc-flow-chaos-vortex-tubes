/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuadraticTangentTrace

/-! Scalar refinement of the unchanged tangent step.
Rows and interval bounds are explicit witnesses; their generation/rounding
algorithms are not mathematical premises. -/

set_option autoImplicit false
namespace ABCFlow.ScalarTangentStep
open QuadraticStepCertificate

def physicalRow (c : QuadraticTangentStepCertificate) (r : RationalVector) : RationalVector :=
  fun k => ∑ i, r i * c.position.inverse i k

theorem coordinates_row (c : QuadraticTangentStepCertificate) (r : RationalVector) (v : Space) :
    rationalRow r (c.position.recenter.coordinates v) = rationalRow (physicalRow c r) v := by
  simp only [rationalRow_apply, FrameRecenterCertificate.coordinates,
    QuadraticStepCertificate.recenter, physicalRow, Rat.cast_sum, Rat.cast_mul]
  simp_rw [Finset.mul_sum, Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro k _
  apply Finset.sum_congr rfl
  intro i _
  ring

def predictorDefect (c : QuadraticTangentStepCertificate) (j : Fin 2)
    (a s : RationalVector) : RationalInterval :=
  ((rowBox a (differenceBox (c.position.linearBox j) (c.position.output.linearFrame j))).add
    (RationalInterval.sum Finset.univ fun k =>
      (QuadraticDoubleton.monomialDirectionBox c.position.input.parameters j k).mul
        (rowBox a (differenceBox (c.position.quadraticBox k) (c.position.output.quadraticFrame k))))).add
    (RationalInterval.sum Finset.univ fun k => (c.inputBox j k).mul
      ((rowBox a (c.position.base.derivativeBox (remainderIndex k))).add
        (RationalInterval.point (-s k))))

def defect (c : QuadraticTangentStepCertificate) (j : Fin 2)
    (r s : RationalVector) : RationalInterval :=
  (predictorDefect c j (physicalRow c r) s).pad
    (rowMagnitude (physicalRow c r) * c.position.input.tangentPad c.inputBox
      (RationalInterval.point c.position.base.position.time) j)

theorem predictor_defect_mem (c : QuadraticTangentStepCertificate) (h : c.check = true)
    {ξ : Fin 2 → ℝ} {ζ : Fin 3 → ℝ} {j : Fin 2}
    (hξ : ∀ k, ξ k ∈ c.position.input.parameters k) (hζ : ∀ k, ζ k ∈ c.inputBox j k)
    (a s : RationalVector) :
    rationalRow a (c.position.input.transportedDirection (c.position.base.position.time : ℝ) ξ j ζ -
      c.position.output.nominalDirection ξ j) - rationalRow s ζ ∈ predictorDefect c j a s := by
  let t : ℝ := c.position.base.position.time
  let x := rationalVector c.position.input.center
  have hp := QuadraticTangentStepCertificate.position_checked h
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
  change rationalRow a (c.position.input.transportedDirection t ξ j ζ -
    c.position.output.nominalDirection ξ j) - rationalRow s ζ ∈ _
  rw [he, map_add, map_add]
  simp only [map_sum, map_smul, smul_eq_mul]
  rw [rationalRow_apply s ζ]
  have hs (v : Fin 3 → ℝ) (A : ℝ) :
      A + ∑ k, ζ k * v k - ∑ k, (s k : ℝ) * ζ k =
      A + ∑ k, ζ k * (v k - (s k : ℝ)) := by
    rw [show A + ∑ k, ζ k * v k - ∑ k, (s k : ℝ) * ζ k =
      A + ((∑ k, ζ k * v k) - ∑ k, (s k : ℝ) * ζ k) by ring]
    rw [← Finset.sum_sub_distrib]
    congr 1
    apply Finset.sum_congr rfl
    intro k _
    ring
  rw [hs]
  apply RationalInterval.add_mem
  · apply RationalInterval.add_mem
    · exact rowBox_mem a (differenceBox_mem (linear_mem hp j) (c.position.output.linearFrame j))
    · apply RationalInterval.sum_mem
      intro k _
      exact RationalInterval.mul_mem (QuadraticDoubleton.monomialDirection_mem hξ j k)
        (rowBox_mem a (differenceBox_mem (quadratic_mem hp k) (c.position.output.quadraticFrame k)))
  · apply RationalInterval.sum_mem
    intro k _
    apply RationalInterval.mul_mem (hζ k)
    simpa only [Rat.cast_neg, sub_eq_add_neg] using RationalInterval.add_mem
      (rowBox_mem a (remainder_mem hp k)) (RationalInterval.mem_point (-s k))

theorem defect_mem (c : QuadraticTangentStepCertificate) (h : c.check = true)
    {ξ : Fin 2 → ℝ} {η ζ : Fin 3 → ℝ} {j : Fin 2}
    (hξ : ∀ k, ξ k ∈ c.position.input.parameters k)
    (hη : ∀ k, η k ∈ c.position.input.remainderBox k) (hζ : ∀ k, ζ k ∈ c.inputBox j k)
    (r s : RationalVector) :
    rationalRow r (c.position.recenter.coordinates
      (flowDerivative (c.position.base.position.time : ℝ) (c.position.input.point ξ η)
        (c.position.input.nominalDirection ξ j + affineCombination c.position.input.remainderFrame ζ) -
        c.position.output.nominalDirection ξ j)) - rationalRow s ζ ∈ defect c j r s := by
  rw [coordinates_row]
  apply RationalInterval.pad_mem (predictor_defect_mem c h hξ hζ (physicalRow c r) s)
  have he : (flowDerivative (c.position.base.position.time : ℝ) (c.position.input.point ξ η)
      (c.position.input.nominalDirection ξ j + affineCombination c.position.input.remainderFrame ζ) -
      c.position.output.nominalDirection ξ j) -
      (c.position.input.transportedDirection (c.position.base.position.time : ℝ) ξ j ζ -
        c.position.output.nominalDirection ξ j) =
      flowDerivative (c.position.base.position.time : ℝ) (c.position.input.point ξ η)
        (c.position.input.nominalDirection ξ j + affineCombination c.position.input.remainderFrame ζ) -
        c.position.input.transportedDirection (c.position.base.position.time : ℝ) ξ j ζ := by abel
  have cancel (A B C : ℝ) : (A - C) - (B - C) = A - B := by ring
  rw [cancel, ← map_sub, he]
  apply (rationalRow_supNorm_le (physicalRow c r) _).trans
  rw [Rat.cast_mul]
  apply mul_le_mul_of_nonneg_left _ (Rat.cast_nonneg.mpr (rowMagnitude_nonneg _))
  exact c.position.input.transportedDirection_error_le
    (by linarith [(AffineStepCertificate.valid_of_check (base_checked
      (QuadraticTangentStepCertificate.position_checked h))).1])
    (RationalInterval.mem_point c.position.base.position.time) hξ hη hζ

def Carries (S : QuadraticTangentState) (r : RationalVector) (I : RationalInterval)
    (ξ : Fin 2 → ℝ) (x : Space) (j : Fin 2) (u : Space) : Prop :=
  S.position.MemAt ξ x ∧ ∃ ζ : Fin 3 → ℝ,
    (∀ k, ζ k ∈ S.tangentBox j k) ∧
    u = S.position.nominalDirection ξ j + affineCombination S.position.remainderFrame ζ ∧
    rationalRow r ζ ∈ I

theorem carries_represents {S : QuadraticTangentState} {r : RationalVector} {I : RationalInterval}
    {ξ : Fin 2 → ℝ} {x u : Space} {j : Fin 2} (h : Carries S r I ξ x j u) :
    S.Represents ξ x j u := by
  obtain ⟨hp, ζ, hζ, hu, _⟩ := h
  exact ⟨hp, ζ, hζ, hu⟩

theorem carries_step (c : QuadraticTangentStepCertificate) (h : c.check = true)
    {r s : RationalVector} {I J : RationalInterval} {j : Fin 2}
    (hbound : (I.add (defect c j r s)).Included J)
    {ξ : Fin 2 → ℝ} {x u : Space} (hx : Carries c.input s I ξ x j u) :
    Carries c.output r J ξ (coverFlow (c.position.base.position.time : ℝ) x) j
      (flowDerivative (c.position.base.position.time : ℝ) x u) := by
  obtain ⟨hp, ζ, hζ, hu, hs⟩ := hx
  have hposition := c.position.sound (QuadraticTangentStepCertificate.position_checked h) hp
  obtain ⟨hξ, η, hη, rfl⟩ := hp
  rw [hu]
  let v := flowDerivative (c.position.base.position.time : ℝ) (c.position.input.point ξ η)
      (c.position.input.nominalDirection ξ j + affineCombination c.position.input.remainderFrame ζ) -
      c.position.output.nominalDirection ξ j
  let ζ' := c.position.recenter.coordinates v
  have reconstruct : affineCombination c.position.output.remainderFrame ζ' = v :=
    c.position.recenter.reconstruct
      (QuadraticStepCertificate.valid_of_check (QuadraticTangentStepCertificate.position_checked h)).2.2.2.2.1 v
  refine ⟨hposition, ζ', ?_, ?_, ?_⟩
  · intro k
    apply RationalInterval.mem_of_included ((QuadraticTangentStepCertificate.valid_of_check h).1 j k)
    have hh := c.transformed_remainder_mem h hξ hη hζ (c.position.inverse k)
    simpa only [ζ', v, rationalRow_apply, FrameRecenterCertificate.coordinates,
      QuadraticStepCertificate.recenter] using hh
  · change _ = c.position.output.nominalDirection ξ j +
      affineCombination c.position.output.remainderFrame ζ'
    rw [reconstruct]
    dsimp only [v]
    abel
  · apply RationalInterval.mem_of_included hbound
    have hd : rationalRow r ζ' - rationalRow s ζ ∈ defect c j r s :=
      defect_mem c h hξ hη hζ r s
    have hh := RationalInterval.add_mem hs hd
    convert hh using 1 <;> ring

end ABCFlow.ScalarTangentStep
