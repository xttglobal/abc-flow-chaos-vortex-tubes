/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.VariationalStepChecker
import ABCFlow.RationalTransportBounds

/-!
# Rational certificates for affine images of the actual flow

The output retains the input affine parameters. Only the centre error,
the error in each transported frame vector, and the proved nonlinear pad
enter the remainder box. Every point of the parameter box is covered.
-/

set_option autoImplicit false

namespace ABCFlow

abbrev RationalVector := Fin 3 → ℚ

def rationalVector (v : RationalVector) : Space := fun i => (v i : ℝ)

def affineCombination {m : ℕ} (A : Fin m → RationalVector) (ξ : Fin m → ℝ) : Space :=
  ∑ j, ξ j • rationalVector (A j)

structure AffineStepCertificate (m : ℕ) where
  position : FlowStepCertificate
  inputFrame : Fin m → RationalVector
  parameters : Fin m → RationalInterval
  outputCenter : RationalVector
  outputFrame : Fin m → RationalVector
  outputRemainder : JetChecker.Box
  derivativeBox : Fin m → JetChecker.Box
  derivativeTube : Fin m → JetChecker.Box
  sinTable : Fin m → JetChecker.Table
  cosTable : Fin m → JetChecker.Table

namespace AffineStepCertificate

def variation {m : ℕ} (c : AffineStepCertificate m) (j : Fin m) : VariationalStepCertificate where
  position := c.position
  directionBox i := RationalInterval.point (c.inputFrame j i)
  outputDirectionBox := c.derivativeBox j
  tubeDirectionBox := c.derivativeTube j
  sinTable := c.sinTable j
  cosTable := c.cosTable j

def inputOffset {m : ℕ} (c : AffineStepCertificate m) (i : Fin 3) : RationalInterval :=
  RationalInterval.sum Finset.univ (fun j => (c.parameters j).mul (RationalInterval.point (c.inputFrame j i)))

def linearRemainder {m : ℕ} (c : AffineStepCertificate m) (i : Fin 3) : RationalInterval :=
  RationalInterval.sum Finset.univ (fun j =>
    (c.parameters j).mul ((c.derivativeBox j i).add (RationalInterval.point (-c.outputFrame j i))))

def remainderCandidate {m : ℕ} (c : AffineStepCertificate m) (i : Fin 3) : RationalInterval :=
  (((c.position.outputBox i).add (RationalInterval.point (-c.outputCenter i))).add
    (c.linearRemainder i)).pad
      (RationalTransportBounds.affinePad (RationalInterval.point c.position.time) c.inputOffset)

def Valid {m : ℕ} (c : AffineStepCertificate m) : Prop :=
  TrigInterval.magnitude (RationalInterval.point c.position.time) < 1 / 3 ∧
    (∀ j : Fin m, (c.variation j).Valid) ∧
    ∀ i : Fin 3, (c.remainderCandidate i).Included (c.outputRemainder i)

instance {m : ℕ} (c : AffineStepCertificate m) : Decidable c.Valid := by
  unfold Valid
  infer_instance

def check {m : ℕ} (c : AffineStepCertificate m) : Bool := c.position.check && decide c.Valid

theorem position_checked {m : ℕ} {c : AffineStepCertificate m} (h : c.check = true) :
    c.position.check = true := by
  simp only [check, Bool.and_eq_true] at h
  exact h.1

theorem valid_of_check {m : ℕ} {c : AffineStepCertificate m} (h : c.check = true) : c.Valid := by
  simp only [check, Bool.and_eq_true] at h
  exact of_decide_eq_true h.2

theorem variation_checked {m : ℕ} {c : AffineStepCertificate m} (h : c.check = true) (j : Fin m) :
    (c.variation j).check = true := by
  simp only [VariationalStepCertificate.check, Bool.and_eq_true]
  exact ⟨position_checked h, decide_eq_true ((valid_of_check h).2.1 j)⟩

theorem inputOffset_mem {m : ℕ} (c : AffineStepCertificate m) (ξ : Fin m → ℝ)
    (hξ : ∀ j, ξ j ∈ c.parameters j) (i : Fin 3) :
    affineCombination c.inputFrame ξ i ∈ c.inputOffset i := by
  have h := RationalInterval.sum_mem Finset.univ
    (fun j => (c.parameters j).mul (RationalInterval.point (c.inputFrame j i)))
    (fun j => ξ j * (c.inputFrame j i : ℝ))
    (fun j _ => RationalInterval.mul_mem (hξ j) (RationalInterval.mem_point _))
  simpa only [affineCombination, Finset.sum_apply, Pi.smul_apply, smul_eq_mul, rationalVector,
    inputOffset] using h

theorem derivative_mem {m : ℕ} (c : AffineStepCertificate m) (h : c.check = true)
    (x : Space) (hx : ∀ i, x i ∈ c.position.initialBox i) (j : Fin m) (i : Fin 3) :
    flowDerivative (c.position.time : ℝ) x (rationalVector (c.inputFrame j)) i ∈ c.derivativeBox j i :=
  (c.variation j).sound (variation_checked h j) x _ hx (fun _ => RationalInterval.mem_point _) i

private theorem coordinate_abs_le_euclideanNorm (v : Space) (i : Fin 3) :
    |v i| ≤ euclideanNorm v := PiLp.norm_apply_le (WithLp.toLp 2 v) i

/-- The remainder covers every affine input point while keeping its exact
parameters in the declared output frame. -/
theorem remainder_mem {m : ℕ} (c : AffineStepCertificate m) (h : c.check = true)
    (x : Space) (hx : ∀ i, x i ∈ c.position.initialBox i) (ξ : Fin m → ℝ)
    (hξ : ∀ j, ξ j ∈ c.parameters j) (i : Fin 3) :
    (coverFlow (c.position.time : ℝ) (x + affineCombination c.inputFrame ξ) -
      rationalVector c.outputCenter - affineCombination c.outputFrame ξ) i ∈ c.outputRemainder i := by
  let t : ℝ := c.position.time
  let δ : Space := affineCombination c.inputFrame ξ
  let p : ℝ := coverFlow t x i - (c.outputCenter i : ℝ) +
    ∑ j, ξ j * (flowDerivative t x (rationalVector (c.inputFrame j)) i - (c.outputFrame j i : ℝ))
  have hp : p ∈ ((c.position.outputBox i).add (RationalInterval.point (-c.outputCenter i))).add
      (c.linearRemainder i) := by
    apply RationalInterval.add_mem
    · simpa only [Rat.cast_neg, ← sub_eq_add_neg] using RationalInterval.add_mem
        (c.position.sound (position_checked h) x hx i) (RationalInterval.mem_point (-c.outputCenter i))
    · apply RationalInterval.sum_mem
      intro j _
      apply RationalInterval.mul_mem (hξ j)
      simpa only [Rat.cast_neg, ← sub_eq_add_neg] using RationalInterval.add_mem
        (c.derivative_mem h x hx j i) (RationalInterval.mem_point (-c.outputFrame j i))
  have hlin : flowDerivative t x δ i =
      ∑ j, ξ j * flowDerivative t x (rationalVector (c.inputFrame j)) i := by
    simp [δ, affineCombination, map_sum, map_smul]
  have he : (coverFlow t (x + δ) - rationalVector c.outputCenter - affineCombination c.outputFrame ξ) i - p =
      (coverFlow t (x + δ) - coverFlow t x - flowDerivative t x δ) i := by
    simp only [Pi.sub_apply, affineCombination, Finset.sum_apply, Pi.smul_apply, smul_eq_mul,
      rationalVector, p, mul_sub, Finset.sum_sub_distrib]
    rw [hlin]
    ring
  apply RationalInterval.mem_of_included ((valid_of_check h).2.2 i)
  apply RationalInterval.pad_mem hp
  change |(coverFlow t (x + δ) - rationalVector c.outputCenter - affineCombination c.outputFrame ξ) i - p| ≤ _
  rw [he]
  exact (coordinate_abs_le_euclideanNorm _ i).trans
    (RationalTransportBounds.affine_error_le (valid_of_check h).1
      (RationalInterval.mem_point c.position.time) x (c.inputOffset_mem ξ hξ))

/-- Acceptance gives an actual affine image inclusion with the same input
parameters and a rigorously enclosed remainder vector. -/
theorem sound {m : ℕ} (c : AffineStepCertificate m) (h : c.check = true)
    (x : Space) (hx : ∀ i, x i ∈ c.position.initialBox i) (ξ : Fin m → ℝ)
    (hξ : ∀ j, ξ j ∈ c.parameters j) :
    ∃ r : Space, (∀ i, r i ∈ c.outputRemainder i) ∧
      coverFlow (c.position.time : ℝ) (x + affineCombination c.inputFrame ξ) =
        rationalVector c.outputCenter + affineCombination c.outputFrame ξ + r := by
  refine ⟨_, c.remainder_mem h x hx ξ hξ, ?_⟩
  abel

end AffineStepCertificate
end ABCFlow
