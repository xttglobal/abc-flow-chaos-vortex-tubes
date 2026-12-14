/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.VariationalStepChecker

/-! Signed short-time padding of a derivative already enclosed at a nominal
time. Both times concern the same original point and tangent vector. -/
set_option autoImplicit false
namespace ABCFlow

def variationalTimePad (δ : ℚ) (U : JetChecker.Box) : ℚ :=
  VariationalChecker.remainderRadius 0 U ⟨-δ, δ⟩

theorem flowDerivative_time_pad_mem (x u : Space) {s t : ℝ}
    {δ : ℚ} (hδ : 0 ≤ δ) (hsmall : δ < 1/2)
    (ht : |t-s| ≤ (δ : ℝ)) {U : JetChecker.Box}
    (hu : ∀ i, flowDerivative s x u i ∈ U i) :
    ∀ i, flowDerivative t x u i ∈ (U i).pad (variationalTimePad δ U) := by
  have hmag : TrigInterval.magnitude (⟨-δ, δ⟩ : RationalInterval) = δ := by
    simp [TrigInterval.magnitude, abs_of_nonneg hδ]
  have hI : TrigInterval.magnitude (⟨-δ, δ⟩ : RationalInterval) < 1/2 := by
    rw [hmag]
    exact hsmall
  have htime : t-s ∈ (⟨-δ, δ⟩ : RationalInterval) := by
    change ((-δ : ℚ) : ℝ) ≤ t-s ∧ t-s ≤ (δ : ℝ)
    rw [Rat.cast_neg]
    exact abs_le.mp ht
  have hs : (δ : ℝ) < ((1/2 : ℚ) : ℝ) := Rat.cast_lt.mpr hsmall
  norm_num only [Rat.cast_div, Rat.cast_one, Rat.cast_ofNat] at hs
  have hlt : |t-s| < (1/2 : ℝ) := ht.trans_lt hs
  have he : flowDerivative t x u =
      flowDerivative (t-s) (coverFlow s x) (flowDerivative s x u) := by
    rw [← ContinuousLinearMap.comp_apply, ← flowDerivative_add]
    congr 2
    ring
  intro i
  apply RationalInterval.pad_mem (hu i)
  have herror := TimeTaylor.coverFlow_fderiv_apply_error 0 (coverFlow s x)
    (flowDerivative s x u) i hlt
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, zero_add, pow_zero, one_mul,
    TimeTaylor.coefficient_zero, (hasFDerivAt_apply i (coverFlow s x)).fderiv,
    ContinuousLinearMap.proj_apply] at herror
  rw [he]
  exact herror.trans (VariationalChecker.remainder_le hI htime hu 0)

end ABCFlow
