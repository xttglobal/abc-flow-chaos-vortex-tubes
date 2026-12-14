/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.AffineStepChecker

/-!
# Checked changes of frame for affine remainders

A rational inverse and interval multiplication certify coordinates in a
new remainder frame. No orthogonality or numerical inverse is assumed.
-/

set_option autoImplicit false

namespace ABCFlow

structure FrameRecenterCertificate where
  frame : Fin 3 → RationalVector
  inverse : Fin 3 → Fin 3 → ℚ
  inputBox : JetChecker.Box
  coordinateBox : JetChecker.Box

namespace FrameRecenterCertificate

def InverseValid (c : FrameRecenterCertificate) : Prop :=
  ∀ i k : Fin 3, (∑ j, c.frame j i * c.inverse j k) = if i = k then 1 else 0

def coordinateCandidate (c : FrameRecenterCertificate) (j : Fin 3) : RationalInterval :=
  RationalInterval.sum Finset.univ (fun i => (RationalInterval.point (c.inverse j i)).mul (c.inputBox i))

def Valid (c : FrameRecenterCertificate) : Prop := c.InverseValid ∧
  ∀ j : Fin 3, (c.coordinateCandidate j).Included (c.coordinateBox j)

instance (c : FrameRecenterCertificate) : Decidable c.Valid := by
  unfold Valid InverseValid
  infer_instance

def check (c : FrameRecenterCertificate) : Bool := decide c.Valid

theorem valid_of_check {c : FrameRecenterCertificate} (h : c.check = true) : c.Valid :=
  of_decide_eq_true h

def coordinates (c : FrameRecenterCertificate) (r : Space) : Fin 3 → ℝ :=
  fun j => ∑ i, (c.inverse j i : ℝ) * r i

theorem reconstruct (c : FrameRecenterCertificate) (h : c.InverseValid) (r : Space) :
    affineCombination c.frame (c.coordinates r) = r := by
  funext i
  have hh (k : Fin 3) : (∑ j, (c.frame j i : ℝ) * (c.inverse j k : ℝ)) =
      if i = k then 1 else 0 := by
    have he := congrArg (fun q : ℚ => (q : ℝ)) (h i k)
    push_cast at he
    by_cases hik : i = k <;> simpa only [hik, if_true, if_false, Rat.cast_one, Rat.cast_zero] using he
  change (∑ j, (c.coordinates r j) • rationalVector (c.frame j)) i = r i
  simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, rationalVector, coordinates]
  calc
    _ = ∑ j, ∑ k, ((c.frame j i : ℝ) * (c.inverse j k : ℝ)) * r k := by
      apply Finset.sum_congr rfl
      intro j _
      rw [Finset.sum_mul]
      apply Finset.sum_congr rfl
      intro k _
      ring
    _ = ∑ k, (∑ j, (c.frame j i : ℝ) * (c.inverse j k : ℝ)) * r k := by
      rw [Finset.sum_comm]
      simp only [Finset.sum_mul]
    _ = r i := by simp_rw [hh]; simp

theorem coordinates_mem (c : FrameRecenterCertificate) (h : c.check = true) (r : Space)
    (hr : ∀ i, r i ∈ c.inputBox i) (j : Fin 3) : c.coordinates r j ∈ c.coordinateBox j := by
  apply RationalInterval.mem_of_included ((valid_of_check h).2 j)
  exact RationalInterval.sum_mem Finset.univ _ _
    (fun i _ => RationalInterval.mul_mem (RationalInterval.mem_point (c.inverse j i)) (hr i))

/-- Every vector in the input remainder box has enclosed coordinates in
the checked new frame. The inverse identity is proved over exact rationals. -/
theorem sound (c : FrameRecenterCertificate) (h : c.check = true) (r : Space)
    (hr : ∀ i, r i ∈ c.inputBox i) :
    ∃ η : Fin 3 → ℝ, (∀ j, η j ∈ c.coordinateBox j) ∧ r = affineCombination c.frame η :=
  ⟨c.coordinates r, c.coordinates_mem h r hr, (c.reconstruct (valid_of_check h).1 r).symm⟩

end FrameRecenterCertificate
end ABCFlow
