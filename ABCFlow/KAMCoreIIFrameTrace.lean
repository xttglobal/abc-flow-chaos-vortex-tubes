/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.DoubletonTangent
import ABCFlow.VariationalTimePad
import ABCFlow.KAMCoreIIReturnTrace

/-! Project the core-ii trace on the final moving frame before boxing.

The field argument is explicit. A caller using the initial field at a return
must first supply the actual deck-closure identity; this module assumes no
closing orbit. The signed-time estimate concerns the same original point and
tangent and preserves the nominal-time frame correlation.
-/
set_option autoImplicit false
noncomputable section
namespace ABCFlow
namespace KAMCoreIIFrameTrace

def dot (a u : Space) : ℝ := ∑ i, a i*u i

def coefficientA (f : Space) : Space :=
  ![-f 1 / KAM.coreIIEvent f, -1-f 1 / KAM.coreIIEvent f, f 1 / KAM.coreIIEvent f]

def coefficientB (f : Space) : Space :=
  ![f 2 / KAM.coreIIEvent f, f 2 / KAM.coreIIEvent f, 1-f 2 / KAM.coreIIEvent f]

theorem trace_eq_dot (f U V : Space) (hs : KAM.coreIIEvent f ≠ 0) :
    KAM.coreIITraceExpression f U V = dot (coefficientA f) U + dot (coefficientB f) V := by
  simp only [KAM.coreIITraceExpression, dot, coefficientA, coefficientB,
    Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two]
  simp only [KAM.coreIIEvent, KAM.normal, ContinuousLinearMap.neg_apply,
    ContinuousLinearMap.add_apply, ContinuousLinearMap.sub_apply,
    ContinuousLinearMap.proj_apply] at hs ⊢
  simp only [div_eq_mul_inv, Matrix.vecHead, Matrix.vecTail, Function.comp_apply,
    Matrix.cons_val_zero, Matrix.cons_val_one, Fin.succ_zero_eq_one]
  ring

def projection (A : JetChecker.Box) (B : Fin 3 → RationalVector)
    (C : JetChecker.Box) : RationalInterval :=
  RationalInterval.sum Finset.univ (fun j => (C j).mul
    (RationalInterval.sum Finset.univ (fun i => (A i).mul (RationalInterval.point (B j i)))))

theorem dot_frame (a : Space) (B : Fin 3 → RationalVector) (ζ : Fin 3 → ℝ) :
    dot a (affineCombination B ζ) = ∑ j, ζ j * (∑ i, a i*(B j i : ℝ)) := by
  simp only [dot, affineCombination, Finset.sum_apply, Pi.smul_apply, smul_eq_mul,
    rationalVector, Fin.sum_univ_three]
  ring

theorem projection_mem (a : Space) {A : JetChecker.Box}
    (ha : ∀ i, a i ∈ A i) (B : Fin 3 → RationalVector) {C : JetChecker.Box} {u : Space}
    (hu : FrameMem B C u) : dot a u ∈ projection A B C := by
  obtain ⟨ζ,hζ,rfl⟩ := hu
  rw [dot_frame]
  apply RationalInterval.sum_mem
  intro j _
  apply RationalInterval.mul_mem (hζ j)
  apply RationalInterval.sum_mem
  intro i _
  exact RationalInterval.mul_mem (ha i) (RationalInterval.mem_point _)

def coefficientMagnitude (A : JetChecker.Box) : ℚ := ∑ i, TrigInterval.magnitude (A i)

theorem dot_error_le (a : Space) {A : JetChecker.Box} (ha : ∀ i, a i ∈ A i)
    (u v : Space) {ε : ℚ} (he : ∀ i, |u i-v i| ≤ (ε : ℝ)) :
    |dot a u-dot a v| ≤ ((coefficientMagnitude A * ε : ℚ) : ℝ) := by
  have hid : dot a u-dot a v = ∑ i, a i*(u i-v i) := by
    simp only [dot, mul_sub, Finset.sum_sub_distrib]
  rw [hid]
  calc
    _ ≤ ∑ i, |a i*(u i-v i)| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ i, (TrigInterval.magnitude (A i) : ℝ)*(ε : ℝ) := by
      apply Finset.sum_le_sum
      intro i _
      rw [abs_mul]
      exact mul_le_mul (TrigInterval.abs_le_magnitude (ha i)) (he i)
        (abs_nonneg _) (by exact_mod_cast VariationalChecker.magnitude_nonneg (A i))
    _ = _ := by simp [coefficientMagnitude, Finset.sum_mul]

/-- An actual coordinate difference estimate, stronger than membership of
the later derivative in a padded coordinate box. -/
theorem time_error_le (x u : Space) {s t : ℝ} {δ : ℚ}
    (hδ : 0 ≤ δ) (hsmall : δ < 1/2) (ht : |t-s| ≤ (δ : ℝ))
    {U : JetChecker.Box} (hu : ∀ i, flowDerivative s x u i ∈ U i) :
    ∀ i, |flowDerivative t x u i-flowDerivative s x u i| ≤ (variationalTimePad δ U : ℝ) := by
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
  have herror := TimeTaylor.coverFlow_fderiv_apply_error 0 (coverFlow s x)
    (flowDerivative s x u) i hlt
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, zero_add, pow_zero, one_mul,
    TimeTaylor.coefficient_zero, (hasFDerivAt_apply i (coverFlow s x)).fderiv,
    ContinuousLinearMap.proj_apply] at herror
  rw [he]
  exact herror.trans (VariationalChecker.remainder_le hI htime hu 0)

def timeCandidate (δ : ℚ) (B : Fin 3 → RationalVector)
    (A D C E : JetChecker.Box) : RationalInterval :=
  ((projection A B C).add (projection D B E)).pad
    (coefficientMagnitude A * variationalTimePad δ (frameBox B C) +
      coefficientMagnitude D * variationalTimePad δ (frameBox B E))

theorem twoRow_time_mem (a b x u v : Space) {A D C E : JetChecker.Box}
    (ha : ∀ i, a i ∈ A i) (hb : ∀ i, b i ∈ D i) (B : Fin 3 → RationalVector)
    {s t : ℝ} (hu : FrameMem B C (flowDerivative s x u))
    (hv : FrameMem B E (flowDerivative s x v)) {δ : ℚ}
    (hδ : 0 ≤ δ) (hsmall : δ < 1/2) (ht : |t-s| ≤ (δ : ℝ)) :
    dot a (flowDerivative t x u)+dot b (flowDerivative t x v) ∈ timeCandidate δ B A D C E := by
  have hn := RationalInterval.add_mem (projection_mem a ha B hu) (projection_mem b hb B hv)
  have heU := dot_error_le a ha (flowDerivative t x u) (flowDerivative s x u)
    (time_error_le x u hδ hsmall ht hu.world_mem)
  have heV := dot_error_le b hb (flowDerivative t x v) (flowDerivative s x v)
    (time_error_le x v hδ hsmall ht hv.world_mem)
  apply RationalInterval.pad_mem hn
  have hid : dot a (flowDerivative t x u)+dot b (flowDerivative t x v) -
      (dot a (flowDerivative s x u)+dot b (flowDerivative s x v)) =
      (dot a (flowDerivative t x u)-dot a (flowDerivative s x u)) +
      (dot b (flowDerivative t x v)-dot b (flowDerivative s x v)) := by ring
  rw [hid]
  exact (abs_add_le _ _).trans (by simpa only [Rat.cast_add] using add_le_add heU heV)

theorem trace_time_mem (f x u v : Space) (hspeed : KAM.coreIIEvent f ≠ 0)
    {A D C E : JetChecker.Box} (ha : ∀ i, coefficientA f i ∈ A i)
    (hb : ∀ i, coefficientB f i ∈ D i) (B : Fin 3 → RationalVector)
    {s t : ℝ} (hu : FrameMem B C (flowDerivative s x u))
    (hv : FrameMem B E (flowDerivative s x v)) {δ : ℚ}
    (hδ : 0 ≤ δ) (hsmall : δ < 1/2) (ht : |t-s| ≤ (δ : ℝ)) :
    KAM.coreIITraceExpression f (flowDerivative t x u) (flowDerivative t x v)
      ∈ timeCandidate δ B A D C E := by
  rw [trace_eq_dot f _ _ hspeed]
  exact twoRow_time_mem (coefficientA f) (coefficientB f) x u v ha hb B hu hv hδ hsmall ht

end KAMCoreIIFrameTrace
end ABCFlow
