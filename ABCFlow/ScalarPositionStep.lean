/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuadraticStep

/-! Scalar remainder transport through an accepted quadratic step.
The additional parameter box is used only for sharper bounds; all input and
output memberships remain those of the original accepted step. -/

set_option autoImplicit false
namespace ABCFlow.ScalarPositionStep
open QuadraticStepCertificate

def physicalRow (c : QuadraticStepCertificate) (r : RationalVector) : RationalVector :=
  fun k => ∑ i, r i * c.inverse i k

theorem coordinates_row (c : QuadraticStepCertificate) (r : RationalVector) (v : Space) :
    rationalRow r (c.recenter.coordinates v) = rationalRow (physicalRow c r) v := by
  simp only [rationalRow_apply, FrameRecenterCertificate.coordinates,
    QuadraticStepCertificate.recenter, physicalRow, Rat.cast_sum, Rat.cast_mul]
  simp_rw [Finset.mul_sum, Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro k _
  apply Finset.sum_congr rfl
  intro i _
  ring

def restricted (D : QuadraticDoubleton) (P : Fin 2 → RationalInterval) : QuadraticDoubleton :=
  { D with parameters := P }

def predictorDefect (c : QuadraticStepCertificate) (P : Fin 2 → RationalInterval)
    (a s : RationalVector) : RationalInterval :=
  (((rowBox a (differenceBox c.base.position.outputBox c.output.center)).add
    (RationalInterval.sum Finset.univ fun k => (P k).mul
      (rowBox a (differenceBox (c.linearBox k) (c.output.linearFrame k))))).add
    (RationalInterval.sum Finset.univ fun k => (QuadraticDoubleton.monomialBox P k).mul
      (rowBox a (differenceBox (c.quadraticBox k) (c.output.quadraticFrame k))))).add
    (RationalInterval.sum Finset.univ fun k => (c.input.remainderBox k).mul
      ((rowBox a (c.base.derivativeBox (remainderIndex k))).add
        (RationalInterval.point (-s k))))

def defect (c : QuadraticStepCertificate) (P : Fin 2 → RationalInterval)
    (r s : RationalVector) : RationalInterval :=
  let D := restricted c.input P
  (predictorDefect c P (physicalRow c r) s).pad
    (rowMagnitude (physicalRow c r) * RationalQuadraticBounds.quadraticLinearPad
      (RationalInterval.point c.base.position.time) D.linearOffsetBox D.nonlinearOffsetBox)

theorem predictor_defect_mem (c : QuadraticStepCertificate) (h : c.check = true)
    {P : Fin 2 → RationalInterval} {ξ : Fin 2 → ℝ} {η : Fin 3 → ℝ}
    (hξ : ∀ k, ξ k ∈ P k) (hη : ∀ k, η k ∈ c.input.remainderBox k)
    (a s : RationalVector) :
    rationalRow a (c.input.transportedPoint (c.base.position.time : ℝ) ξ η -
      c.outputPolynomial ξ) - rationalRow s η ∈ predictorDefect c P a s := by
  let t : ℝ := c.base.position.time
  let x := rationalVector c.input.center
  have he : c.input.transportedPoint t ξ η - c.outputPolynomial ξ =
      ((coverFlow t x - rationalVector c.output.center +
        ∑ j, ξ j • (flowDerivative t x (rationalVector (c.input.linearFrame j)) -
          rationalVector (c.output.linearFrame j))) +
        ∑ j, QuadraticDoubleton.monomials ξ j •
          (QuadraticDoubleton.transportedQuadraticColumns t x c.input.linearFrame
            c.input.quadraticFrame j - rationalVector (c.output.quadraticFrame j))) +
        ∑ j, η j • flowDerivative t x (rationalVector (c.input.remainderFrame j)) := by
    simp only [QuadraticDoubleton.transportedPoint, outputPolynomial, affineCombination,
      map_sum, map_smul, smul_sub, Finset.sum_sub_distrib, x]
    abel
  change rationalRow a (c.input.transportedPoint t ξ η - c.outputPolynomial ξ) -
    rationalRow s η ∈ _
  rw [he, map_add, map_add, map_add]
  simp only [map_sum, map_smul, smul_eq_mul]
  rw [rationalRow_apply s η]
  have hs (v : Fin 3 → ℝ) (A : ℝ) :
      A + ∑ k, η k * v k - ∑ k, (s k : ℝ) * η k =
      A + ∑ k, η k * (v k - (s k : ℝ)) := by
    rw [show A + ∑ k, η k * v k - ∑ k, (s k : ℝ) * η k =
      A + ((∑ k, η k * v k) - ∑ k, (s k : ℝ) * η k) by ring]
    rw [← Finset.sum_sub_distrib]
    congr 1
    apply Finset.sum_congr rfl
    intro k _
    ring
  rw [hs]
  apply RationalInterval.add_mem
  · apply RationalInterval.add_mem
    · apply RationalInterval.add_mem
      · exact rowBox_mem a (differenceBox_mem
          (c.base.position.sound (AffineStepCertificate.position_checked (base_checked h)) _
            (center_mem h)) c.output.center)
      · apply RationalInterval.sum_mem
        intro k _
        exact RationalInterval.mul_mem (hξ k)
          (rowBox_mem a (differenceBox_mem (linear_mem h k) (c.output.linearFrame k)))
    · apply RationalInterval.sum_mem
      intro k _
      exact RationalInterval.mul_mem (QuadraticDoubleton.monomials_mem hξ k)
        (rowBox_mem a (differenceBox_mem (quadratic_mem h k) (c.output.quadraticFrame k)))
  · apply RationalInterval.sum_mem
    intro k _
    simpa only [Rat.cast_neg, sub_eq_add_neg] using RationalInterval.mul_mem (hη k)
      (RationalInterval.add_mem (rowBox_mem a (remainder_mem h k))
        (RationalInterval.mem_point (-s k)))

theorem defect_mem (c : QuadraticStepCertificate) (h : c.check = true)
    {P : Fin 2 → RationalInterval} {ξ : Fin 2 → ℝ} {η : Fin 3 → ℝ}
    (hξ : ∀ k, ξ k ∈ P k) (hη : ∀ k, η k ∈ c.input.remainderBox k)
    (r s : RationalVector) :
    rationalRow r (c.recenter.coordinates
      (coverFlow (c.base.position.time : ℝ) (c.input.point ξ η) - c.outputPolynomial ξ)) -
      rationalRow s η ∈ defect c P r s := by
  rw [coordinates_row]
  apply RationalInterval.pad_mem (predictor_defect_mem c h hξ hη (physicalRow c r) s)
  have cancel (A B C : ℝ) : (A - C) - (B - C) = A - B := by ring
  rw [cancel, ← map_sub]
  have he : (coverFlow (c.base.position.time : ℝ) (c.input.point ξ η) - c.outputPolynomial ξ) -
      (c.input.transportedPoint (c.base.position.time : ℝ) ξ η - c.outputPolynomial ξ) =
      coverFlow (c.base.position.time : ℝ) (c.input.point ξ η) -
        c.input.transportedPoint (c.base.position.time : ℝ) ξ η := by abel
  rw [he]
  apply (rationalRow_supNorm_le (physicalRow c r) _).trans
  rw [Rat.cast_mul]
  apply mul_le_mul_of_nonneg_left _ (Rat.cast_nonneg.mpr (rowMagnitude_nonneg _))
  exact (restricted c.input P).transportedPoint_error_le
    (by linarith [(AffineStepCertificate.valid_of_check (base_checked h)).1])
    (RationalInterval.mem_point c.base.position.time) hξ hη

def Carries (D : QuadraticDoubleton) (r : RationalVector) (I : RationalInterval)
    (ξ : Fin 2 → ℝ) (x : Space) : Prop :=
  (∀ k, ξ k ∈ D.parameters k) ∧ ∃ η : Fin 3 → ℝ,
    (∀ k, η k ∈ D.remainderBox k) ∧ x = D.point ξ η ∧ rationalRow r η ∈ I

theorem carries_memAt {D : QuadraticDoubleton} {r : RationalVector} {I : RationalInterval}
    {ξ : Fin 2 → ℝ} {x : Space} (h : Carries D r I ξ x) : D.MemAt ξ x := by
  obtain ⟨hξ,η,hη,hx,_⟩ := h
  exact ⟨hξ,η,hη,hx⟩

theorem carries_initial {D : QuadraticDoubleton} {ξ : Fin 2 → ℝ} {x : Space}
    (h : D.MemAt ξ x) (r : RationalVector) : Carries D r (rowBox r D.remainderBox) ξ x := by
  obtain ⟨hξ,η,hη,hx⟩ := h
  exact ⟨hξ,η,hη,hx,rowBox_mem r hη⟩

theorem carries_step (c : QuadraticStepCertificate) (h : c.check = true)
    {P : Fin 2 → RationalInterval} {r s : RationalVector} {I J : RationalInterval}
    (hbound : (I.add (defect c P r s)).Included J)
    {ξ : Fin 2 → ℝ} {x : Space} (hP : ∀ k, ξ k ∈ P k)
    (hx : Carries c.input s I ξ x) :
    Carries c.output r J ξ (coverFlow (c.base.position.time : ℝ) x) := by
  obtain ⟨hξ,η,hη,rfl,hs⟩ := hx
  let v := coverFlow (c.base.position.time : ℝ) (c.input.point ξ η) - c.outputPolynomial ξ
  let η' := c.recenter.coordinates v
  have reconstruct : affineCombination c.output.remainderFrame η' = v :=
    c.recenter.reconstruct (valid_of_check h).2.2.2.2.1 v
  refine ⟨fun k => RationalInterval.mem_of_included ((valid_of_check h).2.2.1 k) (hξ k),
    η', ?_, ?_, ?_⟩
  · intro k
    apply RationalInterval.mem_of_included ((valid_of_check h).2.2.2.2.2.1 k)
    have hh := c.transformed_remainder_mem h hξ hη (c.inverse k)
    simpa only [η',v,rationalRow_apply,FrameRecenterCertificate.coordinates,
      QuadraticStepCertificate.recenter] using hh
  · change _ = c.outputPolynomial ξ + affineCombination c.output.remainderFrame η'
    rw [reconstruct]
    dsimp only [v]
    abel
  · apply RationalInterval.mem_of_included hbound
    have hd : rationalRow r η' - rationalRow s η ∈ defect c P r s :=
      defect_mem c h hP hη r s
    have hh := RationalInterval.add_mem hs hd
    convert hh using 1 <;> ring

end ABCFlow.ScalarPositionStep
