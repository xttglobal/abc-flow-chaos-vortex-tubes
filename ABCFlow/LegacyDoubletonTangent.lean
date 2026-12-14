/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.DoubletonStep
import ABCFlow.AffineDerivativeBounds

/-!
# Checked tangent transport in the same moving frame as the positions

A tangent vector is a persistent frame column plus a bounded remainder
in the current three-dimensional frame. Its remainder coordinates are
independent of the position remainder coordinates. The actual spatial
derivative transports every such vector at every represented point.
-/

set_option autoImplicit false

namespace ABCFlow

def Doubleton.TangentMem {m : ℕ} (D : Doubleton m) (E : Fin m → JetChecker.Box)
    (j : Fin m) (u : Space) : Prop :=
  ∃ η : Fin 3 → ℝ, (∀ i, η i ∈ E j i) ∧
    u = rationalVector (D.frame j) + affineCombination D.remainderFrame η

structure DoubletonTangentStepCertificate (m : ℕ) where
  position : DoubletonStepCertificate m
  inputBox : Fin m → JetChecker.Box
  outputBox : Fin m → JetChecker.Box
  offsetRadius : ℚ
  directionRadius : Fin m → ℚ
  tubeBox : Fin m → JetChecker.Box

namespace DoubletonTangentStepCertificate

def coefficients {m : ℕ} (c : DoubletonTangentStepCertificate m)
    (j : Fin m) : Fin (m + 3) → RationalInterval :=
  Fin.addCases (fun k => RationalInterval.point (if k = j then 1 else 0)) (c.inputBox j)

def Valid {m : ℕ} (c : DoubletonTangentStepCertificate m) : Prop :=
  (∀ j : Fin m, c.position.affine.DerivativeRadiiValid (c.coefficients j)
    c.offsetRadius (c.directionRadius j)) ∧
  (∀ j : Fin m, ∀ i : Fin 3, (c.position.affine.transformedDerivativeRemainder (c.coefficients j)
    c.offsetRadius (c.directionRadius j) (c.position.inverse i)).Included (c.outputBox j i)) ∧
  ∀ j : Fin m, ∀ i : Fin 3, (c.position.affine.derivativeTubeCandidate (c.coefficients j)
    c.offsetRadius (c.directionRadius j) i).Included (c.tubeBox j i)

instance {m : ℕ} (c : DoubletonTangentStepCertificate m) : Decidable c.Valid := by
  unfold Valid
  infer_instance

def check {m : ℕ} (c : DoubletonTangentStepCertificate m) : Bool :=
  c.position.check && decide c.Valid

theorem check_of_parts {m : ℕ} (c : DoubletonTangentStepCertificate m)
    (hp : c.position.check = true) (hv : c.Valid) : c.check = true := by
  rw [check, Bool.and_eq_true]
  exact ⟨hp, decide_eq_true hv⟩

theorem position_checked {m : ℕ} {c : DoubletonTangentStepCertificate m} (h : c.check = true) :
    c.position.check = true := by
  simp only [check, Bool.and_eq_true] at h
  exact h.1

theorem valid_of_check {m : ℕ} {c : DoubletonTangentStepCertificate m} (h : c.check = true) : c.Valid := by
  simp only [check, Bool.and_eq_true] at h
  exact of_decide_eq_true h.2

private theorem joined_parameters {m : ℕ} (c : DoubletonTangentStepCertificate m)
    {ξ : Fin m → ℝ} {η : Fin 3 → ℝ}
    (hξ : ∀ j, ξ j ∈ c.position.input.parameters j)
    (hη : ∀ i, η i ∈ c.position.input.remainderBox i) :
    ∀ j, Fin.addCases ξ η j ∈ c.position.affine.parameters j := by
  intro j
  refine Fin.addCases ?_ ?_ j
  · intro k
    simpa only [DoubletonStepCertificate.affine, Fin.addCases_left] using hξ k
  · intro k
    simpa only [DoubletonStepCertificate.affine, Fin.addCases_right] using hη k

private theorem direction_coefficients_mem {m : ℕ} (c : DoubletonTangentStepCertificate m)
    (j : Fin m) {ζ : Fin 3 → ℝ} (hζ : ∀ i, ζ i ∈ c.inputBox j i) :
    ∀ k, Fin.addCases (fun k => if k = j then (1 : ℝ) else 0) ζ k ∈ c.coefficients j k := by
  intro k
  refine Fin.addCases ?_ ?_ k
  · intro l
    by_cases hl : l = j <;>
      simpa only [coefficients, Fin.addCases_left, hl, if_true, if_false, Rat.cast_one, Rat.cast_zero]
        using RationalInterval.mem_point (if l = j then 1 else 0)
  · intro l
    simpa only [coefficients, Fin.addCases_right] using hζ l

private theorem select_column {m : ℕ} (A : Fin m → RationalVector) (j : Fin m) :
    affineCombination A (fun k => if k = j then (1 : ℝ) else 0) = rationalVector (A j) := by
  simp [affineCombination]

private theorem input_direction {m : ℕ} (c : DoubletonTangentStepCertificate m)
    (j : Fin m) (ζ : Fin 3 → ℝ) :
    affineCombination c.position.affine.inputFrame (Fin.addCases (fun k => if k = j then (1 : ℝ) else 0) ζ) =
      rationalVector (c.position.input.frame j) + affineCombination c.position.input.remainderFrame ζ := by
  simp only [DoubletonStepCertificate.affine, affineCombination_join, select_column]

private theorem output_direction {m : ℕ} (c : DoubletonTangentStepCertificate m)
    (j : Fin m) (ζ : Fin 3 → ℝ) :
    affineCombination c.position.affine.outputFrame (Fin.addCases (fun k => if k = j then (1 : ℝ) else 0) ζ) =
      rationalVector (c.position.output.frame j) := by
  simp only [DoubletonStepCertificate.affine, affineCombination_join, select_column,
    affineCombination_zero, add_zero]

/-- The moving-frame remainder encloses the actual derivative of the
flow at every point of the full input set, for every enclosed tangent. -/
theorem sound {m : ℕ} (c : DoubletonTangentStepCertificate m) (h : c.check = true)
    {ξ : Fin m → ℝ} {y u : Space} (hy : c.position.input.MemAt ξ y)
    {j : Fin m} (hu : c.position.input.TangentMem c.inputBox j u) :
    c.position.output.TangentMem c.outputBox j
      (flowDerivative (c.position.position.time : ℝ) y u) := by
  obtain ⟨hξ, η, hη, rfl⟩ := hy
  obtain ⟨ζ, hζ, rfl⟩ := hu
  let r := flowDerivative (c.position.position.time : ℝ) (c.position.input.point ξ η)
    (rationalVector (c.position.input.frame j) + affineCombination c.position.input.remainderFrame ζ) -
      rationalVector (c.position.output.frame j)
  let ζ' := c.position.recenter.coordinates r
  have hr : r = affineCombination c.position.output.remainderFrame ζ' :=
    (c.position.recenter.reconstruct
      (DoubletonStepCertificate.valid_of_check (position_checked h)).2.2.2.1 r).symm
  refine ⟨ζ', ?_, ?_⟩
  · intro i
    have hh := c.position.affine.transformed_derivative_remainder_mem
      (DoubletonStepCertificate.affine_checked (position_checked h)) _
      (DoubletonStepCertificate.center_mem (position_checked h))
      (c.joined_parameters hξ hη) (c.direction_coefficients_mem j hζ)
      ((valid_of_check h).1 j) (c.position.inverse i)
    rw [input_direction, output_direction] at hh
    apply RationalInterval.mem_of_included ((valid_of_check h).2.1 j i)
    simpa only [rationalRow_apply, ζ', r, FrameRecenterCertificate.coordinates,
      DoubletonStepCertificate.recenter, DoubletonStepCertificate.affine, affineCombination_join,
      Doubleton.point, add_assoc] using hh
  · rw [← hr]
    dsimp only [r]
    abel

/-- Tangent enclosures cover every physical time in the step. -/
theorem tube_sound {m : ℕ} (c : DoubletonTangentStepCertificate m) (h : c.check = true)
    {ξ : Fin m → ℝ} {y u : Space} (hy : c.position.input.MemAt ξ y)
    {j : Fin m} (hu : c.position.input.TangentMem c.inputBox j u)
    {t : ℝ} (ht : t ∈ Set.Icc 0 (c.position.position.time : ℝ)) :
    ∀ i, flowDerivative t y u i ∈ c.tubeBox j i := by
  obtain ⟨hξ, η, hη, rfl⟩ := hy
  obtain ⟨ζ, hζ, rfl⟩ := hu
  intro i
  have hh := c.position.affine.derivative_tube_candidate_mem
    (DoubletonStepCertificate.affine_checked (position_checked h)) _
    (DoubletonStepCertificate.center_mem (position_checked h))
    (c.joined_parameters hξ hη) (c.direction_coefficients_mem j hζ)
    ((valid_of_check h).1 j) ht i
  rw [input_direction] at hh
  apply RationalInterval.mem_of_included ((valid_of_check h).2.2 j i)
  simpa only [DoubletonStepCertificate.affine, affineCombination_join, Doubleton.point, add_assoc] using hh

end DoubletonTangentStepCertificate
end ABCFlow
