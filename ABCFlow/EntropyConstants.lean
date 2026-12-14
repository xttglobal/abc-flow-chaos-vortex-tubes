/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic
import ABCFlow.Geometry

/-!
# Exact constants for the eight-vertex renewal graph

These are kernel-checked real inequalities. They do not assert that any
numerical integration enclosure is valid or that the ABC flow has entropy.
The graph and suspension arguments must supply that connection separately.
-/

namespace ABCFlow.EntropyConstants

open Set

noncomputable def renewalPolynomial (x : ℝ) : ℝ := x ^ 8 - x ^ 7 - 1

noncomputable def lowerRoot : ℝ := 12320546314 / 10000000000
noncomputable def upperRoot : ℝ := 12320546315 / 10000000000

theorem polynomial_strictMonoOn : StrictMonoOn renewalPolynomial (Ici 1) := by
  intro x hx y hy hxy
  have hx0 : 0 ≤ x := le_trans (by norm_num) hx
  have hy0 : 0 < y := lt_of_lt_of_le (by norm_num : (0 : ℝ) < 1) hy
  have hp : x ^ 7 ≤ y ^ 7 := pow_le_pow_left₀ hx0 hxy.le 7
  have hs : 0 ≤ x - 1 := sub_nonneg.mpr hx
  calc
    renewalPolynomial x = x ^ 7 * (x - 1) - 1 := by unfold renewalPolynomial; ring
    _ ≤ y ^ 7 * (x - 1) - 1 := sub_le_sub_right (mul_le_mul_of_nonneg_right hp hs) _
    _ < y ^ 7 * (y - 1) - 1 :=
      sub_lt_sub_right (mul_lt_mul_of_pos_left (sub_lt_sub_right hxy 1) (pow_pos hy0 7)) _
    _ = renewalPolynomial y := by unfold renewalPolynomial; ring

theorem exists_root : ∃ x ∈ Icc lowerRoot upperRoot, renewalPolynomial x = 0 := by
  have hlo : renewalPolynomial lowerRoot ≤ 0 := by norm_num [renewalPolynomial, lowerRoot]
  have hhi : 0 ≤ renewalPolynomial upperRoot := by norm_num [renewalPolynomial, upperRoot]
  have hc : Continuous renewalPolynomial := by unfold renewalPolynomial; fun_prop
  exact intermediate_value_Icc (by norm_num [lowerRoot, upperRoot]) hc.continuousOn ⟨hlo, hhi⟩

/-- The unique real root greater than one of `λ⁸ = λ⁷ + 1`. -/
noncomputable def root : ℝ := exists_root.choose

theorem root_bounds : root ∈ Icc lowerRoot upperRoot := exists_root.choose_spec.1

theorem root_equation : root ^ 8 = root ^ 7 + 1 := by
  have := exists_root.choose_spec.2
  change root ^ 8 - root ^ 7 - 1 = 0 at this
  linarith

theorem root_gt_one : 1 < root := by
  have := root_bounds.1
  norm_num [lowerRoot] at this
  linarith

theorem root_unique {x : ℝ} (hx : 1 ≤ x) (heq : x ^ 8 = x ^ 7 + 1) : x = root := by
  apply polynomial_strictMonoOn.injOn hx root_gt_one.le
  have hr := root_equation
  unfold renewalPolynomial
  linarith

theorem log_lowerRoot_gt : 20868320 / 100000000 < Real.log lowerRoot := by
  let z : ℝ := (lowerRoot - 1) / (lowerRoot + 1)
  have h := Real.sum_range_le_log_div
    (show 0 ≤ z by norm_num [z, lowerRoot])
    (show z < 1 by norm_num [z, lowerRoot]) 4
  have hz : (1 + z) / (1 - z) = lowerRoot := by norm_num [z, lowerRoot]
  rw [hz] at h
  norm_num [Finset.sum_range_succ, z, lowerRoot] at h ⊢
  linarith

theorem log_root_gt : 20868320 / 100000000 < Real.log root :=
  log_lowerRoot_gt.trans_le (Real.log_le_log (by norm_num [lowerRoot]) root_bounds.1)

/-- Upper endpoint for the self-loop's return time, from the declared brackets. -/
noncomputable def selfTime : ℝ := 15831648573 / 1000000000

/-- Sum of the eight upper endpoints on the long loop, from the declared brackets. -/
noncomputable def longTime : ℝ :=
  (15831648573 + 15832918442 + 15850425972 + 16038707361 +
    8497021593 + 23520849252 + 15978460006 + 15845149399) / 1000000000

theorem selfTime_eq_declared : selfTime = Geometry.upperTime 0 := by
  norm_num [selfTime, Geometry.upperTime]

theorem longTime_eq_declared : longTime = ∑ i : Fin 8, Geometry.upperTime i.succ := by
  norm_num [longTime, Geometry.upperTime, Fin.sum_univ_succ]

/-- The Parry-weighted expression `M_+` of Theorem A.3, after multiplying numerator
and denominator by `λ`. It is not identified with an integral here. -/
noncomputable def meanTime : ℝ := (root ^ 7 * selfTime + longTime) / (root ^ 7 + 8)

noncomputable def meanTimeUpper : ℝ := 15891927403387943 / 1000000000000000

theorem meanTime_pos : 0 < meanTime := by
  have hr : 0 < root := lt_trans (by norm_num) root_gt_one
  unfold meanTime selfTime longTime
  positivity

theorem meanTime_le : meanTime ≤ meanTimeUpper := by
  have hr0 : 0 < root := lt_trans (by norm_num) root_gt_one
  have hp : lowerRoot ^ 7 ≤ root ^ 7 :=
    pow_le_pow_left₀ (by norm_num [lowerRoot]) root_bounds.1 7
  have hd : 0 < root ^ 7 + 8 := by positivity
  unfold meanTime
  apply (div_le_iff₀ hd).mpr
  have hcoeff : 0 ≤ meanTimeUpper - selfTime := by norm_num [meanTimeUpper, selfTime]
  have hm := mul_le_mul_of_nonneg_right hp hcoeff
  have hn : longTime - 8 * meanTimeUpper ≤ lowerRoot ^ 7 * (meanTimeUpper - selfTime) := by
    norm_num [longTime, meanTimeUpper, lowerRoot, selfTime]
  nlinarith

/-- The numerical rate `(log λ_A)/M_+ > 0.01313139` behind the measure-entropy
bound of Theorem A.3. -/
theorem rate_gt : (1313139 : ℝ) / 100000000 < Real.log root / meanTime := by
  apply (lt_div_iff₀ meanTime_pos).mpr
  have hm := mul_le_mul_of_nonneg_left meanTime_le
    (by norm_num : (0 : ℝ) ≤ 1313139 / 100000000)
  have hn : (1313139 : ℝ) / 100000000 * meanTimeUpper < 20868320 / 100000000 := by
    norm_num [meanTimeUpper]
  exact lt_of_le_of_lt hm (hn.trans log_root_gt)

theorem rate_gt_target : (131 : ℝ) / 10000 < Real.log root / meanTime :=
  lt_trans (by norm_num) rate_gt

end ABCFlow.EntropyConstants
