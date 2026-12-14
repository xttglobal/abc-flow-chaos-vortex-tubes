/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.DoubletonTangent
import ABCFlow.VariationalTimePad

/-! A variable real row acts on the same transported tangent. Correlation in
its nominal moving-frame representation is retained before time padding. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.CorrelatedVariationalTime
open Set

def rowFrameBox (A : JetChecker.Box) (B : Fin 3 → RationalVector)
    (C : JetChecker.Box) : RationalInterval :=
  RationalInterval.sum Finset.univ (fun j => (C j).mul
    (RationalInterval.sum Finset.univ (fun i => (A i).mul (RationalInterval.point (B j i)))))
def rowMagnitude (A : JetChecker.Box) : ℚ := ∑ i, TrigInterval.magnitude (A i)
def candidate (A : JetChecker.Box) (B : Fin 3 → RationalVector)
    (C : JetChecker.Box) (δ : ℚ) : RationalInterval :=
  (rowFrameBox A B C).pad (rowMagnitude A * variationalTimePad δ (frameBox B C))

theorem coordinate_time_error (x u : Space) {s t : ℝ} {δ : ℚ}
    (hδ : 0 ≤ δ) (hsmall : δ < 1/2) (ht : |t-s| ≤ (δ : ℝ))
    {U : JetChecker.Box} (hu : ∀ i, flowDerivative s x u i ∈ U i) (i : Fin 3) :
    |flowDerivative t x u i-flowDerivative s x u i| ≤ (variationalTimePad δ U : ℝ) := by
  have hmag : TrigInterval.magnitude (⟨-δ,δ⟩ : RationalInterval)=δ := by
    simp [TrigInterval.magnitude,abs_of_nonneg hδ]
  have hI : TrigInterval.magnitude (⟨-δ,δ⟩ : RationalInterval)<1/2 := by rw [hmag]; exact hsmall
  have htime : t-s ∈ (⟨-δ,δ⟩ : RationalInterval) := by
    change ((-δ : ℚ) : ℝ) ≤ t-s ∧ t-s ≤ (δ : ℝ)
    rw [Rat.cast_neg]
    exact abs_le.mp ht
  have hs : (δ : ℝ)<1/2 := by
    have h : (δ : ℝ)<((1/2 : ℚ) : ℝ) := Rat.cast_lt.mpr hsmall
    norm_num only [Rat.cast_div,Rat.cast_one,Rat.cast_ofNat] at h
    exact h
  have he : flowDerivative t x u =
      flowDerivative (t-s) (coverFlow s x) (flowDerivative s x u) := by
    rw [← ContinuousLinearMap.comp_apply,← flowDerivative_add]
    congr 2
    ring
  have herror := TimeTaylor.coverFlow_fderiv_apply_error 0 (coverFlow s x)
    (flowDerivative s x u) i (ht.trans_lt hs)
  simp only [Finset.sum_range_succ,Finset.sum_range_zero,zero_add,pow_zero,one_mul,
    TimeTaylor.coefficient_zero,(hasFDerivAt_apply i (coverFlow s x)).fderiv,
    ContinuousLinearMap.proj_apply] at herror
  rw [he]
  exact herror.trans (VariationalChecker.remainder_le hI htime hu 0)

theorem row_time_mem (x u : Space) {s t : ℝ} (A : JetChecker.Box)
    (B : Fin 3 → RationalVector) (C : JetChecker.Box) (a : Fin 3 → ℝ)
    (ha : ∀ i, a i ∈ A i) (hu : FrameMem B C (flowDerivative s x u))
    {δ : ℚ} (hδ : 0 ≤ δ) (hsmall : δ < 1/2) (ht : |t-s| ≤ (δ : ℝ)) :
    (∑ i, a i*flowDerivative t x u i) ∈ candidate A B C δ := by
  have hw := hu.world_mem
  have herr (i : Fin 3) := coordinate_time_error x u hδ hsmall ht hw i
  obtain ⟨η,hη,he⟩ := hu
  have hbase : (∑ i, a i*flowDerivative s x u i) ∈ rowFrameBox A B C := by
    have hb := RationalInterval.sum_mem Finset.univ _ _ (fun j _ =>
      RationalInterval.mul_mem (hη j) (RationalInterval.sum_mem Finset.univ _ _
        (fun i _ => RationalInterval.mul_mem (ha i) (RationalInterval.mem_point (B j i)))))
    have heq : (∑ i, a i*flowDerivative s x u i) =
        ∑ j, η j*(∑ i, a i*(B j i : ℝ)) := by
      rw [he]
      simp only [affineCombination,Finset.sum_apply,Pi.smul_apply,smul_eq_mul,
        rationalVector,Fin.sum_univ_three]
      ring
    rw [heq]
    exact hb
  apply RationalInterval.pad_mem hbase
  have hterm (i : Fin 3) :
      |a i*(flowDerivative t x u i-flowDerivative s x u i)| ≤
        (TrigInterval.magnitude (A i) : ℝ)*(variationalTimePad δ (frameBox B C) : ℝ) := by
    rw [abs_mul]
    exact mul_le_mul (TrigInterval.abs_le_magnitude (ha i)) (herr i)
      (abs_nonneg _) (by exact_mod_cast VariationalChecker.magnitude_nonneg (A i))
  have hsum := (Finset.abs_sum_le_sum_abs
    (fun i : Fin 3 => a i*(flowDerivative t x u i-flowDerivative s x u i)) Finset.univ).trans
      (Finset.sum_le_sum (fun i _ => hterm i))
  simpa only [candidate,rowMagnitude,Rat.cast_mul,Rat.cast_sum,Finset.sum_mul,
    mul_sub,Finset.sum_sub_distrib] using hsum

end ABCFlow.CorrelatedVariationalTime
