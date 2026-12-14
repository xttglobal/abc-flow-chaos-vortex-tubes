/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuadraticCoefficientBounds

/-! Scalar projection before time-polynomial evaluation. Existing coefficient
certificates, original input-direction tails, and local time bounds are retained. -/

set_option autoImplicit false

namespace ABCFlow.TimeProjectedVariation
open QuadraticStepCertificate

def rowPolynomial (n : ℕ) (U : JetChecker.Box) (DS DC : JetChecker.Table)
    (T : RationalInterval) (a : RationalVector) : RationalInterval :=
  RationalInterval.sum (Finset.range (n + 1)) fun k =>
    (T.pow k).mul (rowBox a (JetChecker.position U DS DC k))

def rowStep (n : ℕ) (U : JetChecker.Box) (DS DC : JetChecker.Table)
    (T : RationalInterval) (a : RationalVector) : RationalInterval :=
  (rowPolynomial n U DS DC T a).pad
    (rowMagnitude a * VariationalChecker.remainderRadius n U T)

theorem rowStep_mem {P : ℕ} {U : JetChecker.Box} {S C DS DC : JetChecker.Table}
    (h : JetChecker.check P S C = true)
    (hd : VariationalChecker.check P S C DS DC = true) (x u : Space)
    (hU : ∀ i, u i ∈ U i)
    (hS : ∀ i, Real.sin (x i) ∈ S 0 i) (hC : ∀ i, Real.cos (x i) ∈ C 0 i)
    (hDS : ∀ i, Real.cos (x i) * u i ∈ DS 0 i)
    (hDC : ∀ i, -Real.sin (x i) * u i ∈ DC 0 i)
    {n : ℕ} (hn : n ≤ P + 1) {T : RationalInterval}
    (hT : TrigInterval.magnitude T < 1 / 2)
    {t : ℝ} (ht : t ∈ T) (a : RationalVector) :
    rationalRow a (flowDerivative t x u) ∈ rowStep n U DS DC T a := by
  let p : Space := ∑ k ∈ Finset.range (n + 1),
    t ^ k • (fun i => fderiv ℝ (fun y => TimeTaylor.coefficient k y i) x u)
  have hp : rationalRow a p ∈ rowPolynomial n U DS DC T a := by
    simp only [p, map_sum, map_smul, smul_eq_mul, rowPolynomial]
    apply RationalInterval.sum_mem
    intro k hk
    apply RationalInterval.mul_mem (RationalInterval.pow_mem ht k)
    apply rowBox_mem
    intro i
    exact VariationalChecker.coefficient_mem (JetChecker.valid_of_check h)
      (VariationalChecker.valid_of_check hd) x u hU hS hC hDS hDC
      ((Nat.le_of_lt_succ (Finset.mem_range.mp hk)).trans hn) i
  have hT' : (TrigInterval.magnitude T : ℝ) < 1 / 2 := by
    have hh : (TrigInterval.magnitude T : ℝ) < ((1 / 2 : ℚ) : ℝ) := Rat.cast_lt.mpr hT
    norm_num at hh ⊢
    exact hh
  have hsmall : |t| < 1 / 2 := (TrigInterval.abs_le_magnitude ht).trans_lt hT'
  have he (i : Fin 3) : |(flowDerivative t x u - p) i| ≤
      (VariationalChecker.remainderRadius n U T : ℝ) := by
    simpa only [p, Pi.sub_apply, Finset.sum_apply, Pi.smul_apply, smul_eq_mul,
      flowDerivative] using
      (TimeTaylor.coverFlow_fderiv_apply_error n x u i hsmall).trans
        (VariationalChecker.remainder_le hT ht hU n)
  have hnonneg : 0 ≤ (VariationalChecker.remainderRadius n U T : ℝ) :=
    (abs_nonneg _).trans (he 0)
  have hnorm : ‖flowDerivative t x u - p‖ ≤
      (VariationalChecker.remainderRadius n U T : ℝ) := by
    apply (pi_norm_le_iff_of_nonneg hnonneg).mpr
    intro i
    simpa only [Real.norm_eq_abs] using he i
  apply RationalInterval.pad_mem hp
  change |rationalRow a (flowDerivative t x u) - rationalRow a p| ≤ _
  rw [← map_sub, Rat.cast_mul]
  exact (rationalRow_supNorm_le a _).trans
    (mul_le_mul_of_nonneg_left hnorm (Rat.cast_nonneg.mpr (rowMagnitude_nonneg a)))

def tube (c : VariationalStepCertificate) (a : RationalVector) : RationalInterval :=
  rowStep (c.position.order + 1) c.directionBox c.sinTable c.cosTable
    ⟨0, c.position.time⟩ a

theorem tube_mem (c : VariationalStepCertificate) (h : c.check = true) (x u : Space)
    (hx : ∀ i, x i ∈ c.position.initialBox i) (hu : ∀ i, u i ∈ c.directionBox i)
    {t : ℝ} (ht : t ∈ Set.Icc 0 (c.position.time : ℝ)) (a : RationalVector) :
    rationalRow a (flowDerivative t x u) ∈ tube c a := by
  have hp := VariationalStepCertificate.position_checked h
  obtain ⟨hs, hc⟩ := c.position.input_enclosures hp x hx
  obtain ⟨hds, hdc⟩ := c.input_enclosures h x u hx hu
  have hv := VariationalStepCertificate.valid_of_check h
  have hj : JetChecker.check c.position.order c.position.sinTable c.position.cosTable = true := by
    simp only [FlowStepCertificate.check, Bool.and_eq_true] at hp
    exact hp.2.1
  exact rowStep_mem hj (decide_eq_true hv.2.2.1) x u hu hs hc hds hdc
    le_rfl hv.2.1
    (show t ∈ (⟨0, c.position.time⟩ : RationalInterval) from ⟨by simpa using ht.1, ht.2⟩) a

end ABCFlow.TimeProjectedVariation
