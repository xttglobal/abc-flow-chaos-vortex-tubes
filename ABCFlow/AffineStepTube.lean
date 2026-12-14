/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.AffineStepChecker

/-! # Whole-step tubes for affine images -/

set_option autoImplicit false

namespace ABCFlow.AffineStepCertificate

def tubeCandidate {m : ℕ} (c : AffineStepCertificate m) (i : Fin 3) : RationalInterval :=
  ((c.position.tubeBox i).add (RationalInterval.sum Finset.univ (fun j =>
    (c.parameters j).mul (c.derivativeTube j i)))).pad
      (RationalTransportBounds.affinePad ⟨0, c.position.time⟩ c.inputOffset)

theorem tube_time_small {m : ℕ} {c : AffineStepCertificate m} (h : c.check = true) :
    TrigInterval.magnitude ⟨0, c.position.time⟩ < 1 / 3 := by
  have ht := c.position.time_nonneg (position_checked h)
  have hh := (valid_of_check h).1
  simpa only [TrigInterval.magnitude, RationalInterval.point, abs_zero, abs_of_nonneg ht,
    max_self, max_eq_right ht] using hh

theorem derivative_tube_mem {m : ℕ} (c : AffineStepCertificate m) (h : c.check = true)
    (x : Space) (hx : ∀ i, x i ∈ c.position.initialBox i)
    {t : ℝ} (ht : t ∈ Set.Icc 0 (c.position.time : ℝ)) (j : Fin m) (i : Fin 3) :
    flowDerivative t x (rationalVector (c.inputFrame j)) i ∈ c.derivativeTube j i :=
  (c.variation j).tube_sound (variation_checked h j) x _ hx
    (fun _ => RationalInterval.mem_point _) ht i

/-- The affine tube encloses every input parameter and every physical
time in the step, with the actual flow as its subject. -/
theorem tube_mem {m : ℕ} (c : AffineStepCertificate m) (h : c.check = true)
    (x : Space) (hx : ∀ i, x i ∈ c.position.initialBox i) (ξ : Fin m → ℝ)
    (hξ : ∀ j, ξ j ∈ c.parameters j) {t : ℝ}
    (ht : t ∈ Set.Icc 0 (c.position.time : ℝ)) (i : Fin 3) :
    coverFlow t (x + affineCombination c.inputFrame ξ) i ∈ c.tubeCandidate i := by
  let δ := affineCombination c.inputFrame ξ
  have hp : coverFlow t x i + flowDerivative t x δ i ∈
      (c.position.tubeBox i).add (RationalInterval.sum Finset.univ
        (fun j => (c.parameters j).mul (c.derivativeTube j i))) := by
    apply RationalInterval.add_mem (c.position.tube_sound (position_checked h) x hx ht i)
    have hh := RationalInterval.sum_mem Finset.univ _ _ (fun j _ =>
      RationalInterval.mul_mem (hξ j) (c.derivative_tube_mem h x hx ht j i))
    simpa only [δ, affineCombination, map_sum, map_smul, Finset.sum_apply, Pi.smul_apply,
      smul_eq_mul] using! hh
  apply RationalInterval.pad_mem hp
  have hc : |(coverFlow t (x + δ) - coverFlow t x - flowDerivative t x δ) i| ≤
      euclideanNorm (coverFlow t (x + δ) - coverFlow t x - flowDerivative t x δ) :=
    PiLp.norm_apply_le (WithLp.toLp 2
      (coverFlow t (x + δ) - coverFlow t x - flowDerivative t x δ)) i
  have he := hc.trans (RationalTransportBounds.affine_error_le (tube_time_small h)
    (show t ∈ (⟨0, c.position.time⟩ : RationalInterval) from ⟨by simpa using ht.1, ht.2⟩)
    x (c.inputOffset_mem ξ hξ))
  simpa only [Pi.sub_apply, sub_sub] using he

end ABCFlow.AffineStepCertificate
