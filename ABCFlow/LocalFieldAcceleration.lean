/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.IntervalMeanValue
import ABCFlow.QuadraticStep

/-! Local physical-time event correction retaining the derivative of a
tilted field row. The time interval is justified by the actual hit time. -/
set_option autoImplicit false
namespace ABCFlow.LocalEventAcceleration
open Set QuadraticStepCertificate

def fieldBox (S C : JetChecker.Box) : JetChecker.Box :=
  ![(S 2).add (C 1), (S 0).add (C 2), (S 1).add (C 0)]

def accelerationBox (S C : JetChecker.Box) : JetChecker.Box :=
  let F := fieldBox S C
  ![((C 2).mul (F 2)).add (((S 1).mul (F 1)).neg),
    ((C 0).mul (F 0)).add (((S 2).mul (F 2)).neg),
    ((C 1).mul (F 1)).add (((S 0).mul (F 0)).neg)]

theorem field_mem {S C : JetChecker.Box} {x : Space}
    (hS : ∀ i, Real.sin (x i) ∈ S i) (hC : ∀ i, Real.cos (x i) ∈ C i) :
    ∀ i, field x i ∈ fieldBox S C i := by
  intro i
  fin_cases i
  · exact RationalInterval.add_mem (hS 2) (hC 1)
  · exact RationalInterval.add_mem (hS 0) (hC 2)
  · exact RationalInterval.add_mem (hS 1) (hC 0)

theorem acceleration_mem {S C : JetChecker.Box} {x : Space}
    (hS : ∀ i, Real.sin (x i) ∈ S i) (hC : ∀ i, Real.cos (x i) ∈ C i) :
    ∀ i, jacobian x (field x) i ∈ accelerationBox S C i := by
  have hF := field_mem hS hC
  rw [jacobian_apply]
  have hh (i j : Fin 3) := RationalInterval.add_mem
    (RationalInterval.mul_mem (hC i) (hF i))
    (RationalInterval.neg_mem (RationalInterval.mul_mem (hS j) (hF j)))
  intro i
  fin_cases i
  · simpa [accelerationBox,sub_eq_add_neg] using hh 2 1
  · simpa [accelerationBox,sub_eq_add_neg] using hh 0 2
  · simpa [accelerationBox,sub_eq_add_neg] using hh 1 0

theorem local_position_mem {x : Space} {s t : ℝ} {P : JetChecker.Box} {d : ℚ}
    (hP : ∀ i, coverFlow s x i ∈ P i) (ht : |t-s| ≤ (d : ℝ)) :
    ∀ i, coverFlow t x i ∈ (P i).pad (2*d) := by
  intro i
  apply RationalInterval.pad_mem (hP i)
  have h := (norm_le_pi_norm (coverFlow t x - coverFlow s x) i).trans
    (show ‖coverFlow t x - coverFlow s x‖ ≤ 2 * |t-s| by
      simpa only [dist_eq_norm] using coverFlow_time_dist_le x t s)
  simpa only [Pi.sub_apply,Real.norm_eq_abs,Rat.cast_mul,Rat.cast_ofNat] using
    h.trans (mul_le_mul_of_nonneg_left ht (by norm_num : (0:ℝ) ≤ 2))

theorem local_field_row_mem (L : Space →L[ℝ] ℝ) (x : Space) (s : ℝ)
    {d : ℚ} (hd : 0 ≤ d) {J A : RationalInterval}
    (hJ : L (field (coverFlow s x)) ∈ J)
    (hA : ∀ t ∈ Icc (s-(d:ℝ)) (s+(d:ℝ)),
      L (jacobian (coverFlow t x) (field (coverFlow t x))) ∈ A)
    {t : ℝ} (ht : |t-s| ≤ (d:ℝ)) :
    L (field (coverFlow t x)) ∈ J.add (A.mul ((RationalInterval.point 0).pad d)) := by
  have hd' : (0:ℝ) ≤ d := Rat.cast_nonneg.mpr hd
  apply RationalInterval.scalar_meanValue_mem (convex_Icc _ _)
    (fun u _ => ((L.hasFDerivAt).comp_hasDerivAt u
      ((field_hasFDerivAt _).comp_hasDerivAt u (coverFlow_hasDerivAt x u))).hasDerivWithinAt)
    (show s ∈ Icc (s-(d:ℝ)) (s+(d:ℝ)) from ⟨by linarith,by linarith⟩)
    (show t ∈ Icc (s-(d:ℝ)) (s+(d:ℝ)) from
      ⟨by linarith [(abs_le.mp ht).1],by linarith [(abs_le.mp ht).2]⟩) hJ hA
  apply RationalInterval.pad_mem (RationalInterval.mem_point 0)
  simpa only [Rat.cast_zero,sub_zero] using ht

end ABCFlow.LocalEventAcceleration
