/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Doubleton
import ABCFlow.AffineStepTube
import ABCFlow.AffineFrameBounds

/-!
# Checked transport with a changing remainder frame

The old remainder columns are sent to zero output columns, so their full
transported contribution enters the remainder enclosure. A checked inverse
is applied to each error term before interval boxing. The original
parameters persist.
-/

set_option autoImplicit false

namespace ABCFlow

structure DoubletonStepCertificate (m : ℕ) where
  input : Doubleton m
  output : Doubleton m
  position : FlowStepCertificate
  rawRemainder : JetChecker.Box
  inverse : Fin 3 → Fin 3 → ℚ
  tubeBox : JetChecker.Box
  derivativeBox : Fin (m + 3) → JetChecker.Box
  derivativeTube : Fin (m + 3) → JetChecker.Box
  sinTable : Fin (m + 3) → JetChecker.Table
  cosTable : Fin (m + 3) → JetChecker.Table

namespace DoubletonStepCertificate

def affine {m : ℕ} (c : DoubletonStepCertificate m) : AffineStepCertificate (m + 3) where
  position := c.position
  inputFrame := Fin.addCases c.input.frame c.input.remainderFrame
  parameters := Fin.addCases c.input.parameters c.input.remainderBox
  outputCenter := c.output.center
  outputFrame := Fin.addCases c.output.frame (fun _ => 0)
  outputRemainder := c.rawRemainder
  derivativeBox := c.derivativeBox
  derivativeTube := c.derivativeTube
  sinTable := c.sinTable
  cosTable := c.cosTable

def recenter {m : ℕ} (c : DoubletonStepCertificate m) : FrameRecenterCertificate where
  frame := c.output.remainderFrame
  inverse := c.inverse
  inputBox := c.rawRemainder
  coordinateBox := c.output.remainderBox

def Valid {m : ℕ} (c : DoubletonStepCertificate m) : Prop :=
  (∀ i : Fin 3, (RationalInterval.point (c.input.center i)).Included (c.position.initialBox i)) ∧
    (∀ j : Fin m, (c.input.parameters j).Included (c.output.parameters j)) ∧
    (∀ i : Fin 3, (c.affine.tubeCandidate i).Included (c.tubeBox i)) ∧
    c.recenter.InverseValid ∧
    ∀ j : Fin 3, (c.affine.transformedRemainder (c.inverse j)).Included (c.output.remainderBox j)

instance {m : ℕ} (c : DoubletonStepCertificate m) : Decidable c.Valid := by
  unfold Valid FrameRecenterCertificate.InverseValid
  infer_instance

def check {m : ℕ} (c : DoubletonStepCertificate m) : Bool :=
  c.affine.check && decide c.Valid

theorem affine_checked {m : ℕ} {c : DoubletonStepCertificate m} (h : c.check = true) :
    c.affine.check = true := by
  simp only [check, Bool.and_eq_true] at h
  exact h.1

theorem valid_of_check {m : ℕ} {c : DoubletonStepCertificate m} (h : c.check = true) : c.Valid := by
  simp only [check, Bool.and_eq_true] at h
  exact of_decide_eq_true h.2

theorem center_mem {m : ℕ} {c : DoubletonStepCertificate m} (h : c.check = true) (i : Fin 3) :
    rationalVector c.input.center i ∈ c.position.initialBox i :=
  RationalInterval.mem_of_included ((valid_of_check h).1 i) (RationalInterval.mem_point _)

theorem time_nonneg {m : ℕ} {c : DoubletonStepCertificate m} (h : c.check = true) :
    0 ≤ c.position.time := c.position.time_nonneg (AffineStepCertificate.position_checked (affine_checked h))

private theorem joined_parameters {m : ℕ} (c : DoubletonStepCertificate m)
    {ξ : Fin m → ℝ} {η : Fin 3 → ℝ}
    (hξ : ∀ j, ξ j ∈ c.input.parameters j) (hη : ∀ i, η i ∈ c.input.remainderBox i) :
    ∀ j, Fin.addCases ξ η j ∈ c.affine.parameters j := by
  intro j
  refine Fin.addCases ?_ ?_ j
  · intro k
    simpa only [affine, Fin.addCases_left] using hξ k
  · intro k
    simpa only [affine, Fin.addCases_right] using hη k

/-- Every input point flows into the output affine set with exactly the
same persistent parameter vector. -/
theorem sound {m : ℕ} (c : DoubletonStepCertificate m) (h : c.check = true)
    {ξ : Fin m → ℝ} {y : Space} (hy : c.input.MemAt ξ y) :
    c.output.MemAt ξ (coverFlow (c.position.time : ℝ) y) := by
  obtain ⟨hξ, η, hη, rfl⟩ := hy
  obtain ⟨r, _hr, he⟩ := c.affine.sound (affine_checked h) _ (center_mem h)
    (Fin.addCases ξ η) (joined_parameters c hξ hη)
  let η' := c.recenter.coordinates r
  have hr' : r = affineCombination c.output.remainderFrame η' :=
    (c.recenter.reconstruct (valid_of_check h).2.2.2.1 r).symm
  have hη' (j : Fin 3) : η' j ∈ c.output.remainderBox j := by
    have hh := c.affine.transformed_remainder_mem (affine_checked h) _ (center_mem h)
      (Fin.addCases ξ η) (joined_parameters c hξ hη) (c.inverse j)
    have he' : coverFlow (c.affine.position.time : ℝ)
        (rationalVector c.input.center + affineCombination c.affine.inputFrame (Fin.addCases ξ η)) -
        rationalVector c.affine.outputCenter - affineCombination c.affine.outputFrame (Fin.addCases ξ η) = r := by
      rw [he]
      abel
    rw [he'] at hh
    apply RationalInterval.mem_of_included ((valid_of_check h).2.2.2.2 j)
    simpa only [rationalRow_apply, η', FrameRecenterCertificate.coordinates, recenter] using hh
  refine ⟨fun j => RationalInterval.mem_of_included ((valid_of_check h).2.1 j) (hξ j),
    η', hη', ?_⟩
  simp only [affine, affineCombination_join, affineCombination_zero, add_zero] at he
  rw [hr'] at he
  simpa only [Doubleton.point, recenter, add_assoc] using he

/-- The complete physical-time tube includes every represented point,
including all values of the remainder coordinates. -/
theorem tube_sound {m : ℕ} (c : DoubletonStepCertificate m) (h : c.check = true)
    {ξ : Fin m → ℝ} {y : Space} (hy : c.input.MemAt ξ y)
    {t : ℝ} (ht : t ∈ Set.Icc 0 (c.position.time : ℝ)) :
    ∀ i, coverFlow t y i ∈ c.tubeBox i := by
  obtain ⟨hξ, η, hη, rfl⟩ := hy
  intro i
  apply RationalInterval.mem_of_included ((valid_of_check h).2.2.1 i)
  have hh := c.affine.tube_mem (affine_checked h) _ (center_mem h)
    (Fin.addCases ξ η) (joined_parameters c hξ hη) ht i
  simpa only [affine, affineCombination_join, Doubleton.point, add_assoc] using hh

end DoubletonStepCertificate
end ABCFlow
